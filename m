From: "Golbinex" <Golbinex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] adguardhome: 1.0.0 -> 1.0.2
Date: Thu, 17 Dec 2026 11:51:57 +0000
Message-ID: <598387.rc4961680650@nixpkgs.nixlore.dev>
In-Reply-To: <598387.rc4961446575@nixpkgs.nixlore.dev>
References: <598387@nixpkgs.nixlore.dev> <598387.rc4961446575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598387#discussion_r4961680650
X-GitHub-Login: Golbinex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ad/adguardhome/package.nix b/pkgs/by-name/ad/adguardhome/package.nix
> @@ -59,7 +59,7 @@ buildGoModule (finalAttrs: {
>  
>    passthru = {
>      updateScript = ./update.sh;
> -    schema_version = 34;
> +    schema_version = 35;

Schema version was bumped to `35` at `1.0.0` so this PR actually fixed that. Update to `1.0.0` required some manual changes and I used closed https://github.com/NixOS/nixpkgs/pull/590508 as a base which already didn't include schema version bump.

1.0.0 changelog has `No migration needed: v1.0 keeps the same configuration schema as v0.107.x, so your existing configuration works as is.` sentence which confused me and I didn't check the schema version further.
