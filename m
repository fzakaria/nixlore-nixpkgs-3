From: "ap-1" <ap-1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/28] sequoia-*: use OpenSSL backend for PQC support; sequoia-{wot,git}: update
Date: Sat, 05 Dec 2026 23:52:57 +0000
Message-ID: <598119.rc4814045674@nixpkgs.nixlore.dev>
In-Reply-To: <598119.rc4813763338@nixpkgs.nixlore.dev>
References: <598119@nixpkgs.nixlore.dev> <598119.rc4813763338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598119#discussion_r4814045674
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261205235257.veDgQv7B8DWtfI_LI_F34zDWJVneEIy1UobUJ7C_Bmk@z>

> diff --git a/pkgs/by-name/se/sequoia-sq/package.nix b/pkgs/by-name/se/sequoia-sq/package.nix
> @@ -40,7 +40,16 @@ rustPlatform.buildRustPackage (finalAttrs: {
> [...]
> +  # dev-dependencies force crypto-nettle for tests
> +  checkInputs = [ nettle ];
> +
> +  # OpenSSL backend for PQC support
> +  buildNoDefaultFeatures = true;
> +  buildFeatures = [
> +    "crypto-openssl"
> +    "dane-client"

makes sense, added it
