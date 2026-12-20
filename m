From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mcap-cli: add passthru.tests.full
Date: Sun, 20 Dec 2026 11:18:02 +0000
Message-ID: <560711.rc4992678867@nixpkgs.nixlore.dev>
In-Reply-To: <560711.patch.15e46a8f6846@nixpkgs.nixlore.dev>
References: <560711@nixpkgs.nixlore.dev> <560711.patch.15e46a8f6846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560711#discussion_r4992678867
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261220111802.nREjPabipbElq2ybBUk0LROA8h_db_MTXO2WkE3n0g0@z>

> diff --git a/pkgs/by-name/mc/mcap-cli/package.nix b/pkgs/by-name/mc/mcap-cli/package.nix
> @@ -70,12 +70,38 @@ rustPlatform.buildRustPackage (finalAttrs: {
> [...]
> +      sparseCheckout = [
> +        "go/ros/testdata"
> +        "testdata/bags"
> +        "testdata/db3"
> +        "tests/conformance/data"
> +      ];
> +      fetchLFS = true;
> +      hash = "sha256-lhErIL0hW/XFo8WWTtAc0LewtFFDzX8QvdKksngk2Ow=";

Why not always `fetchLFS`, and then maintain only a single `hash`?
