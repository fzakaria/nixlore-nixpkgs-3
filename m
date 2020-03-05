From: "GRBurst" <GRBurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flutter: init 1.12.13+hotfix.8
Date: Thu, 05 Mar 2020 19:00:51 +0000
Message-ID: <76420.c595392280@nixpkgs.nixlore.dev>
In-Reply-To: <76420@nixpkgs.nixlore.dev>
References: <76420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76420#issuecomment-595392280
X-GitHub-Login: GRBurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Valodim which `android-studio` version and `flutter` version are you using?

In your logs I see android-studio version `3.5.0`, maybe there are some compatibility issues, too?

**Android Studio / Android Plugin 3.6.0 hints**
The current stable version of flutter `1.12.13+hotfix.8` is not compatible with the android plugin version `3.6.0`.

This is however fixed in newer version, e.g. on the `dev` version of flutter.

@babariviere also has a test repo where more recent version are available. So if you run into this issue https://github.com/flutter/flutter/pull/46260 - use the latest version.
Your `flutter` command then becomes `flutter-dev`.

Here is a `default.nix` for your `nix-shell`:
```
{ }:

let

  projectName = "MyApp";

  pkgs = import <nixpkgs> { };
  flutterTestPkgs = (import (builtins.fetchTarball "https://github.com/babariviere/nixpkgs/archive/flutter-testing.tar.gz")   {});
  dartPkgs    = (import (builtins.fetchTarball "https://github.com/GRBurst/nixpkgs/archive/dart.tar.gz")              {});
in
  pkgs.stdenv.mkDerivation {
    name = "${projectName}";
    buildInputs = with pkgs; [
      flutterTestPkgs.flutterPackages.dev
      dartPkgs.dart
      android-studio
      git
    ];

    shellHook=''
      echo -e "\e[0;32mWelcome to ${projectName} Development\e[m"
      echo -e "Path to the Flutter SDK to enter in android-studio:"
      echo -e "\e[0;34m${flutterVersion.unwrapped}\e[m"
      echo -e "It is advised to add \e[1;34mprograms.adb.enable = true;\e[m to your nix configuration"
      echo -e "Furthermore, add your user to the \e[1;34madbusers\e[m group."
      flutter-dev doctor
    '';
  }
```
