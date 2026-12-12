From: "iamanaws" <iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] entire: 0.13.6 -> 0.14.1
Date: Sat, 12 Dec 2026 01:59:04 +0000
Message-ID: <600904.rc4896170563@nixpkgs.nixlore.dev>
In-Reply-To: <600904.patch.127dcf65019d@nixpkgs.nixlore.dev>
References: <600904@nixpkgs.nixlore.dev> <600904.patch.127dcf65019d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600904#discussion_r4896170563
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261212015904.NlWgY-wZP0Olhc1V0kJDqlorJ4kup8U9hOehlHi2uwE@z>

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

don't do this, we got https://github.com/NixOS/nixpkgs/pull/599489 already

let's just target this to staging instead
