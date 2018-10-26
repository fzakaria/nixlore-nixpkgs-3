From: "ChengCat" <ChengCat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: wrapGAppsHook gives unexpected GDK_PIXBUF_MODULE_FILE
Date: Fri, 26 Oct 2018 05:31:23 +0000
Message-ID: <49132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/49132
X-GitHub-Login: ChengCat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
I use a custom modified Nix package. After I upgraded to NixOS 18.09, the icons don't show up.

I tried to narrow the cause down, and found that `wrapGAppsHook` works differently from 18.03 for the following Nix file. I don't understand `strictDeps`, and am not sure whether this is a bug.

### Steps to reproduce
1. Save the following as `test.nix`:
```
{ stdenv, gtkmm3, wrapGAppsHook }:

stdenv.mkDerivation rec {
  name = "test";

  nativeBuildInputs = [ wrapGAppsHook ];
  buildInputs = [ gtkmm3 ];
  strictDeps = true;

  phases = [ "installPhase" "fixupPhase" ];
  
  installPhase = ''
    mkdir -p $out/bin
    touch $out/bin/test
    chmod a+x $out/bin/test
  '';
}
```
2. Run:
```
nix-build -E --no-out-link 'with import <nixpkgs/nixos> {}; pkgs.callPackage ./test.nix { }'
```
3. The resulting wrapper script will contain something like:
```
export GDK_PIXBUF_MODULE_FILE='/nix/store/xxxxxxxxxxxxxxxxxxxxxxxxxx-gdk-pixbuf-2.36.12/lib/gdk-pixbuf-2.0/2.10.0/loaders.cache'
```
But I expect `GDK_PIXBUF_MODULE_FILE` to point into `librsvg`, like what NixOS 18.03 does.

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.76, NixOS, 18.09.932.09195057114 (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.1.1`
 - channels(root): `"nixos-18.09"`
 - channels(cheng): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/49132
