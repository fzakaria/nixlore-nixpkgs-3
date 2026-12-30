From: "ap-1" <ap-1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/28] sequoia-*: use OpenSSL backend for PQC support; sequoia-{wot,git}: update
Date: Wed, 30 Dec 2026 07:15:26 +0000
Message-ID: <598119.rc5095348024@nixpkgs.nixlore.dev>
In-Reply-To: <598119.rc4816910521@nixpkgs.nixlore.dev>
References: <598119@nixpkgs.nixlore.dev> <598119.rc4816910521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598119#discussion_r5095348024
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261230071526.pgztRnGAQWSrmZD8hLgHNdL_USGpf_EoKUYzc2fdnic@z>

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

Updated it to the same comment as sq
