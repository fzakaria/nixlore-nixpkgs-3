From: "Baughn" <Baughn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dwarf-fortress: Fix themes & package Legends Browser
Date: Wed, 04 Jul 2018 21:25:38 +0000
Message-ID: <43043.rc200202716@nixpkgs.nixlore.dev>
In-Reply-To: <43043.rc200200424@nixpkgs.nixlore.dev>
References: <43043@nixpkgs.nixlore.dev> <43043.rc200200424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43043#discussion_r200202716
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

It was the compatibility check. But most of the themes aren't updated to the newest DF version, and they work anyway -- generally the case, of course; the worst case scenario is usually one or two new items reverting to ascii.

Which is to say that I believe the version check does more harm than good in this case, and so there's no reason to maintain it. That is, unless you're offering to test every theme with every bump, in which case I'd be happy to do as you suggest.
