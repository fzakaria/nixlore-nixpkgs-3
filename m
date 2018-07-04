From: "Baughn" <Baughn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dwarf-fortress: Fix themes & package Legends Browser
Date: Wed, 04 Jul 2018 21:40:55 +0000
Message-ID: <43043.rc200203768@nixpkgs.nixlore.dev>
In-Reply-To: <43043.rc200200424@nixpkgs.nixlore.dev>
References: <43043@nixpkgs.nixlore.dev> <43043.rc200200424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43043#discussion_r200203768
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

I'm less sure about soundsense, but it does tend to update along with DF, so probably still yes. The reason I don't want to keep the test for the tilesets is that they don't update that predictably, *and* they by and large keep working anyway.
