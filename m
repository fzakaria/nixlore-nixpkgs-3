From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins: Add --proc flag to update script.
Date: Tue, 31 Mar 2020 11:46:16 +0000
Message-ID: <83798.rc400847724@nixpkgs.nixlore.dev>
In-Reply-To: <83798.rc400847351@nixpkgs.nixlore.dev>
References: <83798@nixpkgs.nixlore.dev> <83798.rc400847351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83798#discussion_r400847724
X-GitHub-Login: Mic92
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

```
if processes == 1:
   results = list(map(prefetch_with_cache, plugin_names))
else:
   pool = Pool(processes=args.proc)
   results = pool.map(prefetch_with_cache, plugin_names)
```
