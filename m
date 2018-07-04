From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dwarf-fortress: Fix themes & package Legends Browser
Date: Wed, 04 Jul 2018 20:57:42 +0000
Message-ID: <43043.rc200200424@nixpkgs.nixlore.dev>
In-Reply-To: <43043.patch.8c7461a34843@nixpkgs.nixlore.dev>
References: <43043@nixpkgs.nixlore.dev> <43043.patch.8c7461a34843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43043#discussion_r200200424
X-GitHub-Login: matthewbauer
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

Can you show what the error was? It may have been the compatible check? If so it may be we just need to add that attribute to the new themes.
