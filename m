From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] vimPlugins: Automate git commits when updating.
Date: Mon, 30 Mar 2020 19:47:40 +0000
Message-ID: <83788.rc400451004@nixpkgs.nixlore.dev>
In-Reply-To: <83788.patch.0a2759483a69@nixpkgs.nixlore.dev>
References: <83788@nixpkgs.nixlore.dev> <83788.patch.0a2759483a69@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83788#discussion_r400451004
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/vim-plugins/update.py b/pkgs/misc/vim-plugins/update.py
> @@ -515,23 +516,29 @@ def is_unexpectedly_dirty(self) -> bool:
> [...]
> -    try:
> -        # synchronous variant for debugging
> -        # results = list(map(prefetch_with_cache, plugin_names))
> -        pool = Pool(processes=30)
> -        results = pool.map(prefetch_with_cache, plugin_names)
> -    finally:
> -        cache.store()
> +    def __call__(self) -> Dict:

I'd prefer to give this function a name, such as `updater.update()`, to be more explicit (`PluginUpdater` doesn't seem "callable" to me).
