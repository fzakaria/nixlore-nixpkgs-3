From: "Baughn" <Baughn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dwarf-fortress: Fix themes & package Legends Browser
Date: Wed, 04 Jul 2018 21:39:52 +0000
Message-ID: <43043.rc200203684@nixpkgs.nixlore.dev>
In-Reply-To: <43043.rc200200424@nixpkgs.nixlore.dev>
References: <43043@nixpkgs.nixlore.dev> <43043.rc200200424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43043#discussion_r200203684
X-GitHub-Login: Baughn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/dwarf-fortress/wrapper/default.nix b/pkgs/games/dwarf-fortress/wrapper/default.nix
> @@ -17,15 +17,15 @@ let
>      else theme;
>  
>    # These are in inverse order for first packages to override the next ones.
> -  pkgs = lib.optional (theme != null) ptheme
> -         ++ lib.optional enableDFHack dfhack_
> +  themePkg = lib.optional (theme != null) ptheme;

Having mismatched versions of dfhack and df would make the game crash unpredictably, so I'm inclined to say yes. There's no reason *not* to update them in lockstep, of course; this just provides a sanity check to make sure we do so.
