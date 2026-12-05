From: "Skyb0rg007" <Skyb0rg007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] sequoia-*: use OpenSSL backend for PQC support; sequoia-{wot,git,chameleon-gnupg}: update
Date: Sat, 05 Dec 2026 22:45:50 +0000
Message-ID: <598119.rc4813797469@nixpkgs.nixlore.dev>
In-Reply-To: <598119.rc4813763338@nixpkgs.nixlore.dev>
References: <598119@nixpkgs.nixlore.dev> <598119.rc4813763338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598119#discussion_r4813797469
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261205224550.OLVW85oHxc9Mh-2XX57GZ5juk-mekYNpKQUqIvF9FAs@z>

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

It doesn't work for me on `master`:

```console
$ ./result/bin/sq network dane search johannes@weberdns.de


  Error: Support for DANE is disabled.
```
