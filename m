From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Refuse to install pkgs without specified license when allowUnfree = false
Date: Wed, 11 Jul 2018 01:06:59 +0000
Message-ID: <43231.c404012483@nixpkgs.nixlore.dev>
In-Reply-To: <43231@nixpkgs.nixlore.dev>
References: <43231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43231#issuecomment-404012483
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A potential issue with something like that is lots of people use stdenv.mkDerivation for stuff outside of Nixpkgs where they may not be as concerned with licensing. It might be better to make sure everything in Nixpkgs has a license through something like make-tarball.nix (https://github.com/nixos/nixpkgs/blob/master/pkgs/top-level/make-tarball.nix#L77-L97) & make it block the channels. This would also be useful for making sure ```builtins.parseDrvName``` works correctly.
