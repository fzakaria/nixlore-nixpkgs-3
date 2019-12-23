From: "babariviere" <babariviere@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: package request: flutter
Date: Mon, 23 Dec 2019 14:13:06 +0000
Message-ID: <36759.c568486120@nixpkgs.nixlore.dev>
In-Reply-To: <36759@nixpkgs.nixlore.dev>
References: <36759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36759#issuecomment-568486120
X-GitHub-Login: babariviere
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For those who want an hacky way to install flutter without linking /lib64 (this is a personal preference), I have created a small script to patch flutter. The only inconvenient is you have to run it every time you upgrade flutter.

Here is the script:
```nix
{config, lib, pkgs, ...}:
let
  flutterDir = "$HOME/flutter";
  patchFlutter = pkgs.writeShellScriptBin "patch-flutter" ''
    isScript() {
        local fn="$1"
        local fd
        local magic
        exec {fd}< "$fn"
        read -r -n 2 -u "$fd" magic
        exec {fd}<&-
        if [[ "$magic" =~ \#! ]]; then return 0; else return 1; fi
    }

    stopNest() { true; }

    source ${<nixpkgs/pkgs/build-support/setup-hooks/patch-shebangs.sh>}
    patchShebangs --build ${flutterDir}/bin/
    find ${flutterDir}/bin/ -executable -type f -exec ${pkgs.patchelf}/bin/patchelf --set-interpreter ${pkgs.glibc}/lib/ld-linux-x86-64.so.2 {} \;
  '';
in {
  environment.systemPackages = [ patchFlutter ]; # install on your system
}
```
To use it, just run:
```
patch-flutter
```
This script assume you have flutter installed at `$HOME/flutter` but you can change it by modifying `flutterDir`.

For first install:
```sh
# unpack flutter as described in Flutter Install
tar xf flutter_*.tar.xz
patch-flutter
# export PATH to make flutter available globally
flutter doctor
```
You also have to export DART_VM_OPTIONS as explained above:
```sh
export DART_VM_OPTIONS=--root-certs-file=/etc/ssl/certs/ca-certificates.crt
```
