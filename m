From: "GRBurst" <GRBurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: package request: flutter
Date: Sat, 25 Jan 2020 17:00:22 +0000
Message-ID: <36759.c578422986@nixpkgs.nixlore.dev>
In-Reply-To: <36759@nixpkgs.nixlore.dev>
References: <36759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36759#issuecomment-578422986
X-GitHub-Login: GRBurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I came across this issue and ran into more issues, especially because the nixos `dart` version is not compatible with the `flutter` version.

For anyone interested, I was able to successfully build a small `flutter` app using this `default.nix`:
```nix
{ }:

let

  projectName = "MyApp";

  pkgs = import <nixpkgs> { };
  flutterPkgs = (import (builtins.fetchTarball "https://github.com/babariviere/nixpkgs/archive/flutter-init.tar.gz")  {});
  dartPkgs    = (import (builtins.fetchTarball "https://github.com/GRBurst/nixpkgs/archive/dart.tar.gz")              {});
in
  pkgs.stdenv.mkDerivation {
    name = "${projectName}";
    buildInputs = with pkgs; [
      flutterPkgs.flutter
      dartPkgs.dart
      android-studio
      git
    ];

    shellHook=''
      echo -e "\e[0;32mWelcome to ${projectName} Development\e[m"
    '';
  }
