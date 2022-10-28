From: "xieby1" <xieby1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package darling
Date: Fri, 28 Oct 2022 03:35:45 +0000
Message-ID: <38628.c1294408232@nixpkgs.nixlore.dev>
In-Reply-To: <38628@nixpkgs.nixlore.dev>
References: <38628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38628#issuecomment-1294408232
X-GitHub-Login: xieby1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried to re-package the prebuilt deb from darling GitHub releases.
Here is the nix code

default.nix
```nix
let
  pkgs = import <nixpkgs> {};
in {darling-bin = pkgs.callPackage ./darling-bin.nix {};}
```
darling-bin.nix
```nix
{lib, stdenv, fetchurl, dpkg, fakeroot}:
let
  version = "11.5_alpharelease1";
  rpath = ":${stdenv.cc.cc.lib}/lib64";
  src = fetchurl {
    url = "https://github.com/darlinghq/darling/releases/download/v0.1.20220929_update_sources_11_5/darling_0.1.20220929.focal_amd64.deb";
    sha256 = "1jjk2rpqzy1qh5w44vxjsacws04sdaclmk923d1n1wymkgadkcl2";
  };
in
stdenv.mkDerivation {
  pname = "darling-bin";
  inherit version;
  inherit src;
  buildInputs = [ dpkg fakeroot ];
  dontUnpack = true;
  installPhase = ''
    mkdir -p $out
    fakeroot dpkg-deb -x $src $out
    mv $out/usr/* $out/
    rm -r $out/usr
  '';
  postFixup = ''
    for file in $(find $out -type f \( -perm /0111 -o -name \*.so\* \) ); do
      patchelf --set-interpreter "$(cat $NIX_CC/nix-support/dynamic-linker)" "$file" || true
      patchelf --set-rpath ${rpath}:$out/lib/x86_64-linux-gnu $file || true
    done
  '';
}
```
Save these  2 snippets as default.nix and darling-bin.nix, then run `nix-build`.

With 2 problems:
1. darling needs setuid/setgid perms, while nix-build would fail if dpkg-deb -x executed directly.
  I use fakeroot to ignore this problem.
2. darlingserver always fails. I am not a darling expert, have no idea.
