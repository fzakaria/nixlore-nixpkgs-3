From: "nioncode" <nioncode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flutter: init 1.12.13+hotfix.8
Date: Sat, 04 Apr 2020 08:59:38 +0000
Message-ID: <76420.c608998796@nixpkgs.nixlore.dev>
In-Reply-To: <76420@nixpkgs.nixlore.dev>
References: <76420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76420#issuecomment-608998796
X-GitHub-Login: nioncode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@babariviere Thank you very much for this PR! I created a nix-shell based on the merge commit and flutter itself works great, but I have a problem with Android Studio: the built-in Terminal always closes immediately after opening it, so it is unusable (which also prevents me from using adb since the cmdline adb version seems to be incompatible with the studio one and they kill each other all the time, losing the adb wifi connection to the device).

Do you have a working Android Studio terminal that works with your flutter packages (flutter stable channel)? If so, please let me know the version of Android Studio (or even better the nixpkgs commit ref) you are using, since I have been fighting with this without success.

My nix-shell:
```
{ pkgs ? import <nixpkgs> {} }:

  # Use a pinned version of the first merged flutter release.
  let
  flutter = (import (builtins.fetchTarball {
    url = "https://github.com/NixOS/nixpkgs/archive/1992768157d7456748ec28e01c8952cf09b53fbf.tar.gz";
    # Hash obtained using `nix-prefetch-url --unpack <url>`
    sha256 = "1mqdgyrgi2b0z77366x0b2js1xzj2j7s4ww33p6gzgp4kvw9yzny";
    }) {}).flutterPackages.stable;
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
