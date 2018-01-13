From: "vaibhavsagar" <vaibhavsagar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Sync all-cabal-hashes with a38a3e2
Date: Sat, 13 Jan 2018 07:17:07 +0000
Message-ID: <32096.c357415563@nixpkgs.nixlore.dev>
In-Reply-To: <32096@nixpkgs.nixlore.dev>
References: <32096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32096#issuecomment-357415563
X-GitHub-Login: vaibhavsagar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This works without any issues:
```nix
let
  inherit (import <nixpkgs> {}) fetchFromGitHub fetchurl lib stdenv;
  patch = fetchurl {
    url = "https://patch-diff.githubusercontent.com/raw/NixOS/nixpkgs/pull/32096.diff";
    sha256 = "1pxx8br2b9h4fwk8kskhq4i5f73cbywaf587vpf272z5lgqsb1fd";
  };
  nixpkgs = fetchFromGitHub {
    owner = "NixOS";
    repo = "nixpkgs-channels";
    rev = "0653b73bf61f3a23d28c38ab7e9c69a318d433de";
    sha256 = "0s9m3g6nj7bflmrbhx8pcna6s8c9npn75p8ngyj5s8zbdaj7rs7l";
  };
  patched   = stdenv.mkDerivation {
    name = "patched-nixpkgs";
    src = nixpkgs;
    patches = [ patch ];
    installPhase = ''
      mkdir $out
      cp -R . $out/
    '';
  };
in (import patched {}).pkgs.haskellPackages.callHackage "ipython-kernel" "0.9.0.0" {}
```
Is there a more comprehensive test you had in mind?
