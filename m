From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins: Fix update.py, add/update plugins
Date: Mon, 10 Sep 2018 21:47:09 +0000
Message-ID: <46496.rc216483745@nixpkgs.nixlore.dev>
In-Reply-To: <46496.patch.8f4c5c72accb@nixpkgs.nixlore.dev>
References: <46496@nixpkgs.nixlore.dev> <46496.patch.8f4c5c72accb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46496#discussion_r216483745
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/vim-plugins/update.py b/pkgs/misc/vim-plugins/update.py
> @@ -292,7 +292,7 @@ def generate_nix(plugins: List[Tuple[str, Plugin]]):
>      name = "{plugin.normalized_name}-{plugin.version}";
>      src = fetchFromGitHub {{
>        owner = "{owner}";
> -      repo = "{plugin.name}";
> +      repo = "{repo}";

oh, snap. I wonder why I was able to build all plugins. I blame fixed-input derivations for that.
