From: "laMudri" <laMudri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: siunitx in latex is broken
Date: Mon, 20 Jun 2016 17:51:29 +0000
Message-ID: <16366.c227217361@nixpkgs.nixlore.dev>
In-Reply-To: <16366@nixpkgs.nixlore.dev>
References: <16366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16366#issuecomment-227217361
X-GitHub-Login: laMudri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Confirmed on `nixos-unstable` using this `default.nix`:
``` nix
let
  pkgs = import <nixpkgs> {};
  inherit (pkgs) stdenv texlive;

  tex-env = texlive.combine {
    inherit (texlive) scheme-small siunitx;
  };
in stdenv.mkDerivation {
  name = "siunitx-test";
  src = ./.;
  buildInputs = [ tex-env ];
}
```
