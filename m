From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] sequoia-*: use OpenSSL backend for PQC support; sequoia-{wot,git,chameleon-gnupg}: update
Date: Sun, 06 Dec 2026 13:12:41 +0000
Message-ID: <598119.rc4816910521@nixpkgs.nixlore.dev>
In-Reply-To: <598119.patch.72e402c336b7@nixpkgs.nixlore.dev>
References: <598119@nixpkgs.nixlore.dev> <598119.patch.72e402c336b7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598119#discussion_r4816910521
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261206131241.82Abs7I61xyenZtR8QvIOoS1KfRBq39aqGJ67a2WHBU@z>

> diff --git a/pkgs/by-name/se/sequoia-sop/package.nix b/pkgs/by-name/se/sequoia-sop/package.nix
> @@ -32,11 +32,16 @@ rustPlatform.buildRustPackage (finalAttrs: {
> [...]
>    ];
>  
> -  buildFeatures = [ "cli" ];
> +  # OpenSSL backend for PQC support
> +  buildNoDefaultFeatures = true;
> +  buildFeatures = [
> +    "cli"
> +    "crypto-openssl"

Same here regardin the comments please...
