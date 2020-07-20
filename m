From: "Galagora" <Galagora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Android Studio needs a new maintainer
Date: Mon, 20 Jul 2020 21:36:50 +0000
Message-ID: <88071.c661346491@nixpkgs.nixlore.dev>
In-Reply-To: <88071@nixpkgs.nixlore.dev>
References: <88071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/88071#issuecomment-661346491
X-GitHub-Login: Galagora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@meutraa, if you want to easily test the new versions (after forking, cloning, branching, and bumping the version), create a directory, say, `~/nix-contrib`, and add a `default.nix` file with the following code (assuming you cloned nixpkgs to `~/nixpkgs`):
```lang-nix
{nixpkgs ? (import ../nixpkgs {})}:
let
  pkgs = with nixpkgs; [
    androidStudioPackages.stable
    androidStudioPackages.dev
  ];
in nixpkgs.stdenv.mkDerivation {
    name = "env";
    buildInputs = pkgs;
}
```
`cd` into the directory, run `nix-shell`, then run `android-studio` or `android-studio-dev` inside the nix shell. Then you don't have to add the packages to your user environment.
