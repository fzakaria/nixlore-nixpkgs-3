From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] npm-cache-prefetch: allow to fetch multiple lock files into single cache
Date: Sat, 25 Jul 2026 20:20:05 +0000
Message-ID: <545734.rc3650951556@nixpkgs.nixlore.dev>
In-Reply-To: <545734.patch.d0960c00e52e@nixpkgs.nixlore.dev>
References: <545734@nixpkgs.nixlore.dev> <545734.patch.d0960c00e52e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545734#discussion_r3650951556
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260725202005.WY5NGFy4GVfv187iegZq3v-kv5WDAz0AUFnfAJBcG_s@z>

> diff --git a/pkgs/build-support/node/prefetch-npm-deps/src/main.rs b/pkgs/build-support/node/prefetch-npm-deps/src/main.rs
> @@ -449,14 +462,22 @@ fn main() -> anyhow::Result<()> {
> [...]
>      packages.into_par_iter().try_for_each(|package| {
> +        let key = format!("make-fetch-happen:request-cache:{}", package.url);
> +        let integrity = package.integrity().map(ToString::to_string);
> +
> +        // Skip download if this dependency is already in the cache (reentrant prefetch).
> +        if cache.has(&key, integrity.as_deref()) {
> +            info!("Skipping already-cached dependency: {}", package.name);
> +            return Ok(());

Here we shortcut the download, if we have the entry cached already, also saving on downloads.
