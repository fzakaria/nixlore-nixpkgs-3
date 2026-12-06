From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] sequoia-*: use OpenSSL backend for PQC support; sequoia-{wot,git,chameleon-gnupg}: update
Date: Sun, 06 Dec 2026 13:13:21 +0000
Message-ID: <598119.rc4816912926@nixpkgs.nixlore.dev>
In-Reply-To: <598119.patch.82d0a664eea6@nixpkgs.nixlore.dev>
References: <598119@nixpkgs.nixlore.dev> <598119.patch.82d0a664eea6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598119#discussion_r4816912926
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261206131321.R0aHfJ4K6Sye-Kq5zrpeDoHQE1iSwSXDZUAyYGtwRAc@z>

> diff --git a/pkgs/by-name/se/sequoia-sqv/package.nix b/pkgs/by-name/se/sequoia-sqv/package.nix
> @@ -28,8 +28,13 @@ rustPlatform.buildRustPackage (finalAttrs: {
> [...]
>    buildInputs = [
> -    nettle
> +    openssl
>    ];
> +
> +  # OpenSSL backend for PQC support
> +  buildNoDefaultFeatures = true;
> +  buildFeatures = [ "crypto-openssl" ];

Same here regarding the comment relevance.
