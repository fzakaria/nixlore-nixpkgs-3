From: "ap-1" <ap-1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/28] sequoia-*: use OpenSSL backend for PQC support; sequoia-{wot,git}: update
Date: Wed, 30 Dec 2026 07:15:39 +0000
Message-ID: <598119.rc5095349598@nixpkgs.nixlore.dev>
In-Reply-To: <598119.rc4816912926@nixpkgs.nixlore.dev>
References: <598119@nixpkgs.nixlore.dev> <598119.rc4816912926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598119#discussion_r5095349598
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261230071539.xHEgKA1Zx8Q5ywF_lhVBbnninSmKsc321_MAL7DVvN4@z>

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

Updated it to the same comment as sq
