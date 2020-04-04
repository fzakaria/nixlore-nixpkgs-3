From: "nioncode" <nioncode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: flutter: fails to install dev version
Date: Sat, 04 Apr 2020 19:31:03 +0000
Message-ID: <84267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/84267
X-GitHub-Login: nioncode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When trying to install `flutterPackages.dev`, the build fails with:
```
applying patch /nix/store/z9dhfw6dwj8v8w7j0alxpjw0ygvrsij2-disable-auto-update.patch
/nix/store/h1fh4y7vkhh46x6z6g032jrmv71bx8km-stdenv-linux/setup: line 952: /nix/store/z9dhfw6dwj8v8w7j0alxpjw0ygvrsij2-disable-auto-update.patch: No such file or directory
builder for '/nix/store/8gn009izaswzbblf4cb9hjblgpy0kzsp-flutter-dev-1.15.3-unwrapped.drv' failed with exit code 1
error: build of '/nix/store/8gn009izaswzbblf4cb9hjblgpy0kzsp-flutter-dev-1.15.3-unwrapped.drv', '/nix/store/zcrgv86jp8q8y78db2xyz4lvbajs50ki-flutter-dev-1.15.3.drv' failed
```
To reproduce, use the following shell.nix and run it with `nix-shell`:
```
{ pkgs ? import <nixpkgs> {} }:

  # Use a pinned version of the first merged flutter release.
  let
  flutter = (import (builtins.fetchTarball {
    url = "https://github.com/NixOS/nixpkgs/archive/1992768157d7456748ec28e01c8952cf09b53fbf.tar.gz";
    # Hash obtained using `nix-prefetch-url --unpack <url>`
    sha256 = "1mqdgyrgi2b0z77366x0b2js1xzj2j7s4ww33p6gzgp4kvw9yzny";
    }) {}).flutterPackages.dev;
  in

  # We use the version of android studio that is in the flutter derivation, since
  # all other versions that we tried had a crashing dart analyzer.
  let
  android-studio = (import (builtins.fetchTarball {
    url = "https://github.com/NixOS/nixpkgs/archive/1992768157d7456748ec28e01c8952cf09b53fbf.tar.gz";
    # Hash obtained using `nix-prefetch-url --unpack <url>`
    sha256 = "1mqdgyrgi2b0z77366x0b2js1xzj2j7s4ww33p6gzgp4kvw9yzny";
    }) {}).androidStudioPackages.stable;
  in

  pkgs.stdenv.mkDerivation {
    name = "env";
    buildInputs = with pkgs; [
      flutter
      android-studio
    ];

    shellHook=''
      echo -e "Path to the Flutter SDK to enter in android-studio:"
      echo -e "\e[0;34m${flutter.unwrapped}\e[m"
      echo -e "It is advised to add \e[1;34mprograms.adb.enable = true;\e[m to your nix configuration"
      echo -e "Furthermore, add your user to the \e[1;34madbusers\e[m group."
    '';
  }
```
I think this happens because of the symlink of the `disable-auto-update.patch`, which seems to be resolved while running the build and in that case the symlink target `../beta/disable-auto-update.patch` does not exist.

/cc @babariviere

btw: could you please also add support for the latest beta / dev / stable releases?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/84267
