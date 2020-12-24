From: "bobrik" <bobrik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go: support for aarch64 via binary bootstrap
Date: Thu, 24 Dec 2020 22:23:42 +0000
Message-ID: <27651.rc548756637@nixpkgs.nixlore.dev>
In-Reply-To: <27651.patch.bd269cd8f2d9@nixpkgs.nixlore.dev>
References: <27651@nixpkgs.nixlore.dev> <27651.patch.bd269cd8f2d9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27651#discussion_r548756637
X-GitHub-Login: bobrik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -5569,9 +5569,18 @@ with pkgs;
> [...]
> -  go_bootstrap = callPackage ../development/compilers/go/1.4.nix {
> -    inherit (darwin.apple_sdk.frameworks) Security;
> -  };
> +  go_bootstrap = if stdenv.isAarch64 then
> +    srcOnly {
> +      name = "go-1.8-linux-arm64-bootstrap";
> +      src = fetchurl {
> +        url = "https://cache.xor.us/go-1.8-linux-arm64-bootstrap.tar.xz";

* `cache.xor.us` now presents the cert for `blog.xor.us`, breaking TLS
* even if you allow certificate mismatch, URL returns 404
