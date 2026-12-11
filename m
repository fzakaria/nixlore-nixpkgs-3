From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sqlite: fix cross-musl testrunner
Date: Fri, 11 Dec 2026 18:30:00 +0000
Message-ID: <592996.rc4892092737@nixpkgs.nixlore.dev>
In-Reply-To: <592996.patch.be8fec8149f2@nixpkgs.nixlore.dev>
References: <592996@nixpkgs.nixlore.dev> <592996.patch.be8fec8149f2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592996#discussion_r4892092737
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261211183000.RbTxlFajd8k8r2OsAMeOpH-nwQB75ZRy8pn_e4gvZRc@z>

> diff --git a/pkgs/development/libraries/sqlite/default.nix b/pkgs/development/libraries/sqlite/default.nix
> @@ -172,6 +195,10 @@ stdenv.mkDerivation (finalAttrs: {
>      echo ""
>      echo "NIX_CFLAGS_COMPILE = $NIX_CFLAGS_COMPILE"
>      echo ""
> +  ''
> +  + lib.optionalString stdenv.hostPlatform.isMusl ''
> +    # musl's default 128 KiB thread stack overflows in multi-threaded debug tests (e.g. notify2.test)
> +    export NIX_LDFLAGS="$NIX_LDFLAGS -z stack-size=2097152"

Can you tell me how to reproduce the failure this fixes? The build still succeeded without this hunk for me, on both aarch64-linux and x86_64-linux.
