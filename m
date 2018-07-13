From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] dwarf-fortress: Refactor, round 2: let the user pick which version of the lazy pack to install
Date: Fri, 13 Jul 2018 19:51:21 +0000
Message-ID: <43470.rc202455798@nixpkgs.nixlore.dev>
In-Reply-To: <43470.rc202434486@nixpkgs.nixlore.dev>
References: <43470@nixpkgs.nixlore.dev> <43470.rc202434486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43470#discussion_r202455798
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/dwarf-fortress/default.nix b/pkgs/games/dwarf-fortress/default.nix
> @@ -59,7 +75,6 @@ let
>  
>      legends-browser = callPackage ./legends-browser {};
>  
> -    twbt = callPackage ./twbt {};

Correct. Check out mifki/df-twbt:patches.hpp; there is a large if/elif defined(DF_$VERSION) chain. That version code is originally set in mifki's Makefile.
