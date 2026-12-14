From: "m0nhawk" <m0nhawk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] entire: 0.13.6 -> 0.14.1
Date: Mon, 14 Dec 2026 18:34:45 +0000
Message-ID: <600904.rc4918205148@nixpkgs.nixlore.dev>
In-Reply-To: <600904.rc4896170563@nixpkgs.nixlore.dev>
References: <600904@nixpkgs.nixlore.dev> <600904.rc4896170563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600904#discussion_r4918205148
X-GitHub-Login: m0nhawk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261214183445.k4F8UWQd_BRnhREnOKbuYWsAnmQj0Vi_SIxkZOs7-n8@z>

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

I have removed the override, but I thought all changes should go through master to staging-next to staging, I was following [rfc#26](https://github.com/NixOS/rfcs/blob/32c871cae67fec997c9af2bf15f4a9e41d885109/rfcs/0026-staging-workflow.md#detailed-design) for my past PRs. Which doesn't seem to be the case with the linked PR and I am not sure if merging this to staging makes sense...
