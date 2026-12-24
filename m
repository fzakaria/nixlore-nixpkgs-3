From: "m0nhawk" <m0nhawk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] entire: 0.13.6 -> 0.14.1
Date: Thu, 24 Dec 2026 18:26:29 +0000
Message-ID: <600904.rc5049153635@nixpkgs.nixlore.dev>
In-Reply-To: <600904.rc4896170563@nixpkgs.nixlore.dev>
References: <600904@nixpkgs.nixlore.dev> <600904.rc4896170563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600904#discussion_r5049153635
X-GitHub-Login: m0nhawk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/en/entire/package.nix b/pkgs/by-name/en/entire/package.nix
> @@ -2,27 +2,45 @@
> [...]
>    stdenv,
>    writableTmpDirAsHomeHook,
>    nix-update-script,
>  }:
>  
> -buildGo127Module (finalAttrs: {
> +let
> +  # Entire requires Go 1.27.5 or newer.

I have rebased on top of master with 1.27.5.
