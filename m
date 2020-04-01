From: "ryneeverett" <ryneeverett@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins: Add --proc flag to update script.
Date: Wed, 01 Apr 2020 17:08:34 +0000
Message-ID: <83798.rc401774073@nixpkgs.nixlore.dev>
In-Reply-To: <83798.rc400847351@nixpkgs.nixlore.dev>
References: <83798@nixpkgs.nixlore.dev> <83798.rc400847351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83798#discussion_r401774073
X-GitHub-Login: ryneeverett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/vim-plugins/update.py b/pkgs/misc/vim-plugins/update.py
> @@ -491,9 +499,7 @@ def main() -> None:
>      prefetch_with_cache = functools.partial(prefetch, cache=cache)
>  
>      try:
> -        # synchronous variant for debugging
> -        # results = list(map(prefetch_with_cache, plugin_names))
> -        pool = Pool(processes=30)
> +        pool = Pool(processes=args.proc)
>          results = pool.map(prefetch_with_cache, plugin_names)

But how is a single thread harder to debug? `pdb` still works...
