From: "ap-1" <ap-1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/28] sequoia-*: use OpenSSL backend for PQC support; sequoia-{wot,git}: update
Date: Wed, 30 Dec 2026 07:12:31 +0000
Message-ID: <598119.rc5095326659@nixpkgs.nixlore.dev>
In-Reply-To: <598119.rc4816904119@nixpkgs.nixlore.dev>
References: <598119@nixpkgs.nixlore.dev> <598119.rc4816904119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598119#discussion_r5095326659
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261230071231.4RW0TNW30GCAsmXNo_2_y0z9JmcPEbKL4j6LXKfOspk@z>

> diff --git a/pkgs/by-name/se/sequoia-sq/package.nix b/pkgs/by-name/se/sequoia-sq/package.nix
> @@ -40,7 +40,16 @@ rustPlatform.buildRustPackage (finalAttrs: {
> [...]
> +
> +  # dev-dependencies force crypto-nettle for tests
> +  checkInputs = [ nettle ];
> +
> +  # OpenSSL backend for PQC support
> +  buildNoDefaultFeatures = true;
> +  buildFeatures = [
> +    "crypto-openssl"

I intended for this comment to explain the `buildNoDefaultFeatures` line, so I rewrote it to say that Nettle is being disabled here
