From: "io12" <io12@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Snap support
Date: Sun, 31 Jul 2022 10:09:16 +0000
Message-ID: <30336.c1200392822@nixpkgs.nixlore.dev>
In-Reply-To: <30336@nixpkgs.nixlore.dev>
References: <30336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30336#issuecomment-1200392822
X-GitHub-Login: io12
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> there are any started work/idea to solve snap/flatpak issue? i know we can install flatpak but seems to be more intuitity to build declaritevely with nix

I started working on this recently and there are a few issues.

1. [Building a Flatpak app and all its runtimes from scratch is surprisingly hard](https://ranfdev.com/blog/flatpak-builds-are-not-reproducible/), so it's probably worth starting with prebuilt binaries from Flathub.
2. Flatpak doesn't have the equivalent of `PATH` (or if it does, I can't find it). It installs everything into the same directory (by default `/var/lib/flatpak`) and you can change the default by setting an environment variable, but you can't have multiple directories used at once. I have a wrapper script around Flatpak that emulates `PATH`-like behavior with OverlayFS, but there might be a better solution.
3. I don't know of an easy way to get hashes for Nix's fixed-output derivations. My understanding is that Flathub is an OSTree repo where each branch is a runtime or app, and you download apps/runtimes by fetching to your local OSTree repo in `/var/lib/flatpak/repo`. Unfortunately it seems harder than downloading a tarball where you can just get the sha256 from the website. The only way I came up with is to download every app and runtime and hash each one, but Flathub stores lots of data and that takes a long time (my Python script seems like it will finish in about a week at the current rate).
4. Every file in a Flatpak app/runtime is hard linked to a content-addressed object store in the OSTree repo. This is how flatpak deduplicates files. If two files in separate apps/runtimes have the same hash, they will both be hard linked to the same file in the OSTree repo. My current OverlayFS hack doesn't do any deduplication. One idea is to replace OSTree's content-addressed file store `/var/lib/flatpak/repo/objects` with Nix's `/nix/store`. Every file in every app/runtime would have its own Nix store entry and be hard linked to files in other entries for the runtime and app file trees. This might be hard to implement but possible I think?

Code so far (very WIP)
```nix
let
  pkgs = import <nixpkgs> { };

  inherit (pkgs)
    stdenv fetchurl python39Packages bubblewrap fuse ostree git lzip
    writeShellApplication runCommand flatpak cacert writeText stdenvNoCC
    writeShellScript mount util-linux lib;

  buildbox-casd = stdenv.mkDerivation {
    pname = "buildbox-casd";
    version = "x86_64-linux-20191104-598100dd";
    src = fetchurl {
      url =
        "https://buildbox-casd-binaries.nyc3.cdn.digitaloceanspaces.com/buildbox-casd-x86_64-linux-20191104-598100dd.tar.xz";
      sha256 =
        "fa9b46ec50b6abb6177c53d78b0ebe4d2544f1131c2d962f13685fd736d34f09";
    };
    sourceRoot = ".";
    installPhase = ''
      mkdir -p $out/bin
      cp buildbox-casd $out/bin
    '';
  };
  buildstream = python39Packages.buildPythonPackage rec {
    pname = "buildstream";
    version = "1.6.6";
    src = fetchurl {
      url =
        "https://github.com/apache/buildstream/archive/refs/tags/${version}.tar.gz";
      sha256 = "sha256-bfQUHWBRm/3otPEAZVO5GARUVQ9HCqfhmKHrkiOYu4k=";
    };
    doCheck = false;
    nativeBuildInputs = [ bubblewrap ];
    propagatedBuildInputs = [ bubblewrap ] ++ (with python39Packages; [
      pytest-runner
      click
      pluginbase
      ujson
      grpcio
      jinja2
      ruamel-yaml
      psutil
      setuptools
    ]);
    postPatch = ''
      substituteInPlace requirements/requirements.in \
        --replace 'ruamel.yaml < 0.17' 'ruamel.yaml'
    '';
    preFixup = ''
      wrapProgram $out/bin/bst \
        --prefix LD_LIBRARY_PATH ":" "${fuse}/lib"
    '';
  };
  buildstream-external = python39Packages.buildPythonPackage rec {
    pname = "BuildStream-external";
    version = "0.28.1";
    src = python39Packages.fetchPypi {
      inherit pname version;
      sha256 = "sha256-sUf97hvPeZaRlVBiOEGPaxUdYXrKUrjMUSz8CDHgNzQ=";
    };
    doCheck = false;
    nativeBuildInputs = with python39Packages; [
      setuptools_scm
      pytest-runner
      requests
    ];
    propagatedBuildInputs = with python39Packages; [ toml ];
  };
  freedesktop-sdk = stdenv.mkDerivation rec {
    pname = "freedesktop-sdk";
    version = "21.08.14";
    src = fetchurl {
      url =
        "https://gitlab.com/freedesktop-sdk/freedesktop-sdk/-/archive/freedesktop-sdk-${version}/freedesktop-sdk-freedesktop-sdk-${version}.tar.gz";
      sha256 = "sha256-uCe3pJ0DVdZgjL0MOL8iDCwCKdwz3Wp1SKvfn9DBbaU=";
    };
    nativeBuildInputs = [ buildstream buildstream-external ostree git lzip ];
  };
  wrappedFlatpakScriptRoot = writeShellScript "wrapped-flatpak-script-root" ''
    set -eu

    tmp=$(mktemp -d)
    mnt=$tmp/mnt
    out=$tmp/out
    scratch=$tmp/scratch
    mkdir $mnt $out $scratch
    if [ -n "''${NIX_FLATPAK_PATH:-}" ] && [ -n "''${NIX_FLATPAK_OUT:-}" ]
    then
        ${util-linux}/bin/mount -t overlay overlay \
            -o lowerdir="$NIX_FLATPAK_PATH",upperdir="$out",workdir="$scratch" \
            "$mnt"
    elif [ -n "''${NIX_FLATPAK_PATH:-}" ] && [ -z "''${NIX_FLATPAK_OUT:-}" ]
    then
        if grep --silent ":" <<< "$NIX_FLATPAK_PATH"
        then
            ${util-linux}/bin/mount -t overlay overlay -o lowerdir="$NIX_FLATPAK_PATH" "$mnt"
        else
            ${util-linux}/bin/mount --bind $NIX_FLATPAK_PATH $mnt
        fi
    elif [ -z "''${NIX_FLATPAK_PATH:-}" ] && [ -n "''${NIX_FLATPAK_OUT:-}" ]
    then
        ${util-linux}/bin/mount --bind $out $mnt
    fi
    cmd="$1"
    shift
    FLATPAK_SYSTEM_DIR=/dev/null FLATPAK_USER_DIR=$mnt \
        ${flatpak}/bin/flatpak "$cmd" --user "$@"
    ${util-linux}/bin/umount --quiet $mnt || true
    if [ -n "''${NIX_FLATPAK_OUT:-}" ]
    then
        mkdir -p $NIX_FLATPAK_OUT
        cp -r $out/* "$NIX_FLATPAK_OUT"
    fi
    rm -rf "$tmp"
  '';
  wrappedFlatpakScript = writeShellScript "wrapped-flatpak-script" ''
    ${util-linux}/bin/unshare -rm ${wrappedFlatpakScriptRoot} "$@"
  '';
  wrappedFlatpak = stdenvNoCC.mkDerivation {
    name = "wrapped-flatpak";
    setupHook = writeText "wrapped-flatpak-setup-hook" ''
      addNixFlatpakPath () {
        addToSearchPath NIX_FLATPAK_PATH "$1/flatpak"
      }
      addEnvHooks "$hostOffset" addNixFlatpakPath
      addEnvHooks "$targetOffset" addNixFlatpakPath
    '';
    dontUnpack = true;
    dontPatch = true;
    dontConfigure = true;
    dontBuild = true;
    installPhase = ''
      mkdir -p $out/bin
      cp ${wrappedFlatpakScript} $out/bin/wrapped-flatpak
    '';
  };
  flathubRef = fetchurl {
    url = "https://flathub.org/repo/flathub.flatpakrepo";
    hash = "sha256-M3HdJQ5h2eFjNjAHP+/aFTzUQm9y9K+gwzc64uj+oDo=";
  };
  # flathub = runCommand "flathub" {
  #   src = flathubRef;
  #   nativeBuildInputs = [ wrappedFlatpak cacert ];
  #   outputHashMode = "recursive";
  #   outputHash = "sha256-Yg6nULmySnFtYFTnOqS8EjiFZzj08VHsolg4oFjXSSU=";
  # } ''
  #   FLATPAK_USER_DIR=$out/flatpak wrapped-flatpak remote-add --no-use-for-deps flathub $src
  # '';
  getFromFlathub =
    { kind ? "app", id, arch ? "x86_64", branch ? "stable", runtime ? null, commit, hash }:
    assert lib.assertOneOf "kind" kind ["app" "runtime"];
    let isApp = kind == "app";
    in stdenvNoCC.mkDerivation rec {
      name = "flathub-${kind}-${id}-${arch}-${branch}";
      propagatedBuildInputs = [ wrappedFlatpak ] ++ lib.optional isApp runtime;
      data = runCommand "${name}-data" {
        nativeBuildInputs = [ wrappedFlatpak cacert ]
          ++ lib.optional isApp runtime;
        outputHashMode = "recursive";
        outputHash = hash;
      } (let
        ref = "${kind}/${id}/${arch}/${branch}";
      in ''
        tmp=$(mktemp -d)
        flathub=$tmp/flathub
        latest=$tmp/latest
        mkdir $flathub $latest
        NIX_FLATPAK_OUT=$flathub wrapped-flatpak remote-add flathub ${flathubRef}
        NIX_FLATPAK_PATH=$flathub NIX_FLATPAK_OUT=$latest \
            wrapped-flatpak install --noninteractive flathub ${ref}
        NIX_FLATPAK_PATH=$latest:$flathub NIX_FLATPAK_OUT=$out \
            wrapped-flatpak upgrade --noninteractive --commit=${commit} ${ref}
        rm -rf $tmp
        chmod --recursive 755 $out/repo
        rm -rf $out/repo
        ${lib.optionalString isApp "rm -rf $out/runtime"}
      '');
      dontUnpack = true;
      dontPatch = true;
      dontConfigure = true;
      dontBuild = true;
      installPhase = ''
        mkdir $out
        cp -r $data $out/flatpak
      '';
      dontStrip = true;
      dontMoveSbin = true;
      dontPatchELF = true;
      dontPatchShebangs = true;
      dontPruneLibtoolFiles = true;
      forceShare = [ ];
    };
  flathub =
    map (attrs: getFromFlathub (attrs // { hash = "sha256-8kClhHDeMxVuLB9pTlqJ0W1azvfOc8NDuwMXE3ilfu8="; }))
    (lib.importJSON ./generated.json);
  flathub-org-kde-platform = getFromFlathub {
    id = "org.kde.Platform";
    branch = "5.15-21.08";
    commit = "3c43f9d549f9296bdbde365db039e4c8d6dff8c5fd6ff189385de176ac5cfd2e";
    hash = "sha256-8kClhHDeMxVuLB9pTlqJ0W1azvfOc8NDuwMXE3ilfu8=";
  };
  flathub-org-flatpak-qtdemo = getFromFlathub {
    id = "org.flatpak.qtdemo";
    runtime = flathub-org-kde-platform;
    commit = "35ca03c3a7d951314f9e877044db554424bc803206e95c0b77a316e36aafc3d3";
    hash = "sha256-yQZa/f3BvNp/VOa3kCmt7kmTIhyqR2Zk78sqFIzU6ow=";
  };
in builtins.head flathub
```
```python
import tempfile
import subprocess
import os
import json
import shutil
import pathlib
from tqdm import tqdm

import gi

gi.require_version("Flatpak", "1.0")
from gi.repository import Flatpak, GLib

GENERATED_PATH = "generated.json"


def setup_env():
    os.environ["FLATPAK_SYSTEM_DIR"] = "/dev/null"
    os.environ["FLATPAK_USER_DIR"] = tempfile.TemporaryDirectory().name


def add_flathub():
    subprocess.run(
        [
            "flatpak",
            "remote-add",
            "--user",
            "flathub",
            "https://flathub.org/repo/flathub.flatpakrepo",
        ]
    )


def get_ref_metadata(ref):
    key_file = GLib.KeyFile()
    key_file.load_from_bytes(ref.get_metadata(), GLib.KeyFileFlags.NONE)
    return key_file


def get_sha256(ref, info):
    subprocess.run(
        [
            "flatpak",
            "install",
            "--user",
            "--noninteractive",
            "flathub",
            ref,
        ]
    )
    subprocess.run(
        [
            "flatpak",
            "upgrade",
            "--user",
            "--noninteractive",
            "--commit",
            info["commit"],
            ref,
        ]
    )
    dir = pathlib.Path(os.environ["FLATPAK_USER_DIR"])
    shutil.rmtree(dir / "repo")
    if Flatpak.Ref.parse(ref).get_kind() == Flatpak.RefKind.APP:
        shutil.rmtree(dir / "runtime")
    sha256 = subprocess.run(
        ["nix-hash", "--type", "sha256", dir], stdout=subprocess.PIPE
    ).stdout.decode("utf-8")
    shutil.rmtree(dir)
    add_flathub()
    return sha256


def get_ref_info(ref):
    metadata = get_ref_metadata(ref)
    return {
        "runtime": metadata.get_string("Application", "runtime")
        if metadata.has_group("Application")
        else None,
        "commit": ref.get_commit(),
    }


def get_refs_info(refs):
    return {ref.format_ref_cached(): get_ref_info(ref) for ref in refs}


def main():
    setup_env()
    add_flathub()
    refs = Flatpak.Installation.new_user().list_remote_refs_sync("flathub")
    refs_info = get_refs_info(refs)
    if os.path.exists(GENERATED_PATH):
        with open(GENERATED_PATH, "r") as f:
            old_refs_info = json.load(f)
        updated_refs = {
            ref: info
            for (ref, info) in refs_info.items()
            if info["commit"] != old_refs_info[ref]["commit"]
        }
        for ref, info in tqdm(updated_refs.items()):
            info["sha256"] = get_sha256(ref, info)
    else:
        for ref, info in tqdm(refs_info.items()):
            info["sha256"] = get_sha256(ref, info)
    with open(GENERATED_PATH, "w") as f:
        json.dump(refs_info, f, indent=4)


if __name__ == "__main__":
    main()
```
