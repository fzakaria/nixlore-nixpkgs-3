From: "rntpts" <rntpts@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/lk-jwt-service: migrate to rfc42-style options
Date: Fri, 04 Dec 2026 23:44:14 +0000
Message-ID: <597271.rc4807378919@nixpkgs.nixlore.dev>
In-Reply-To: <597271.patch.81d706a7b253@nixpkgs.nixlore.dev>
References: <597271@nixpkgs.nixlore.dev> <597271.patch.81d706a7b253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597271#discussion_r4807378919
X-GitHub-Login: rntpts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261204234414.Xi0rKInM6vWLZXbseH63jy4_xHfpMVjSaX_gPMh4rRY@z>

> diff --git a/nixos/tests/matrix/lk-jwt-service.nix b/nixos/tests/matrix/lk-jwt-service.nix
> @@ -5,21 +5,68 @@
> [...]
> +      keyFileContent = builtins.toFile "lk-jwt-service-key" "f6lQGaHtM5HfgZjIcec3cOCRfiDqIine4CpZZnqdT5cE";
> +
> +      # example as config from upstream documentation
> +      appserviceConfig = builtins.toFile "lk-jwt-service.json" (
> +        builtins.toJSON {
> +          id = "lk-jwt-service";
> +          as_token = "<random token 1>";
> +          hs_token = "<random token 2>";

Yes, these literal strings work.
