From: "knightfemale" <knightfemale@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] binance: init at 2.6.1
Date: Mon, 21 Dec 2026 12:30:45 +0000
Message-ID: <604289.rc5001119002@nixpkgs.nixlore.dev>
In-Reply-To: <604289.patch.8103258ee06a@nixpkgs.nixlore.dev>
References: <604289@nixpkgs.nixlore.dev> <604289.patch.8103258ee06a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604289#discussion_r5001119002
X-GitHub-Login: knightfemale
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261221123045._98OaTbkvXYac7gbz5F50mtAlYRkKTrVfCfOl2I4ejA@z>

> diff --git a/pkgs/by-name/bi/binance/package.nix b/pkgs/by-name/bi/binance/package.nix
> @@ -0,0 +1,103 @@
> [...]
> +
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "binance";
> +  version = "2.6.1";
> +
> +  src = fetchurl {
> +    url = "https://download.binance.com/desktop/linux/production/binance-${finalAttrs.version}-amd64-linux.deb";
> +    hash = "sha512-plYOMx1lt+/esU8bRVmNVNmtJCoZalaPCPkoDUlrGV7TzeRfZ2xeVzSem0HJYfGsLSZCZ7OY/w4EGbAE1IFmPA==";

```suggestion
    hash = "sha256-dYDJBKSGe4QPS9xDu+R/IDoUiJPpaaF0XhGjLM4ctK0=";
```

Small consistency suggestion: the source hash is currently `sha512-...`. Nix accepts this, but `nix-update` (and therefore `nix-update-script`) prefetches with `outputHashAlgo = "sha256"`, so the first automated update would rewrite it to a `sha256-...` SRI hash anyway. Could we switch to the equivalent SHA-256 hash now to avoid that extra diff?
