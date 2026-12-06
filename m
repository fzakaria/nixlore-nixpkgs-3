From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] sequoia-*: use OpenSSL backend for PQC support; sequoia-{wot,git,chameleon-gnupg}: update
Date: Sun, 06 Dec 2026 13:09:50 +0000
Message-ID: <598119.rc4816895778@nixpkgs.nixlore.dev>
In-Reply-To: <598119.rc4813763338@nixpkgs.nixlore.dev>
References: <598119@nixpkgs.nixlore.dev> <598119.rc4813763338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598119#discussion_r4816895778
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261206130950.3W1gE5dOpoFN7MkiOTChAFYQteSnhUxrNHhFSvT72Zw@z>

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

> ```
> ./result/bin/sq network dane search johannes@weberdns.de
> ```
That's weird - the following works for me with `sequoia-sq` from current branch `master`:
```
$ nix run -f. sequoia-sq -- network search --use-dane true johannes@weberdns.de
Found 1 certificate related to the query:

 - D7FBF2103E544EAAEA110CEAEBF2B4F78FD23A68
   - Johannes Weber (ONLY-TEST) <johannes@weberdns.de> (UNAUTHENTICATED)
   - created 2017-10-04 15:39:52 UTC
   - not valid: No binding signature at time 2026-12-06T13:08:47Z
   - found via: hkps://keyserver.ubuntu.com, hkps://sks.pod01.fleetstreetops.com
Imported 1 new certificate, updated 0 certificates, 0 certificates unchanged, 0 errors.
```
