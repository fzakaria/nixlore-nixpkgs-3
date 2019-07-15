From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vimPlugins.coc-nvim: 0.0.72 -> 0.0.73 (and change override)
Date: Mon, 15 Jul 2019 09:30:13 +0000
Message-ID: <64749.rc303351702@nixpkgs.nixlore.dev>
In-Reply-To: <64749.patch.a23a09ba841b@nixpkgs.nixlore.dev>
References: <64749@nixpkgs.nixlore.dev> <64749.patch.a23a09ba841b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64749#discussion_r303351702
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/vim-plugins/overrides.nix b/pkgs/misc/vim-plugins/overrides.nix
> @@ -119,20 +119,22 @@ self: super: {
> [...]
> -
> -  });
> +  # coc.nvim requires a build/index.js file that's only available in the release version. As such,
> +  # auto-updating isn't possible with the current script since master doesn't contain this file.
> +  # The previous fix for this added the index.js file in for a given release, but this caused
> +  # issues since when vimPlugins was auto-updated, the override wasn't always updated, resulting in
> +  # the index.js file being out of sync with the rest of the plugin. This override solves that
> +  # problem by completely overriding the plugin with a release version.

We don't need this much comment. One can use git blame to see a full explanation.
You could narrow it down to "only official releases contains the required index.js file"
