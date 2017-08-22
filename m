From: "m0rphism" <m0rphism@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Agda unable to compile base library
Date: Tue, 22 Aug 2017 21:17:04 +0000
Message-ID: <28466.c324154257@nixpkgs.nixlore.dev>
In-Reply-To: <28466@nixpkgs.nixlore.dev>
References: <28466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28466#issuecomment-324154257
X-GitHub-Login: m0rphism
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can confirm the issue.

As a temporary workaround I've used the Agda package from an older nixpkgs revision by adding a package override to my `~/.nixpkgs/config.nix`

    {
      packageOverrides = pkgs :
        let
          fetchNixPkgs = { rev, sha256 }:
            pkgs.fetchFromGitHub {
              inherit sha256 rev;
              owner = "NixOS";
              repo = "nixpkgs-channels";
            };
          pinnedPkgs = import (fetchNixPkgs {
            rev = "2180d2c1180b04b14877cccad841fdb06941255a";
            sha256 = "0kf5babd9y7r5wz4982m637x65lh8m4qma6gpc9mix1bxp2bvh8q";
          }) {};
        in {
          pinned = pinnedPkgs;
        };
    }

and installing it via

    nix-env -f "<nixpkgs>" -iA pinned.haskellPackages.Agda

For details on the workaround see [this blog post](http://edwtjo.me/posts/2016-04-24-installing-older-pkgs-in-nixos/).
