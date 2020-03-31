From: "ryneeverett" <ryneeverett@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] vimPlugins: Automate git commits when updating.
Date: Tue, 31 Mar 2020 00:44:12 +0000
Message-ID: <83788.rc400577476@nixpkgs.nixlore.dev>
In-Reply-To: <83788.rc400441001@nixpkgs.nixlore.dev>
References: <83788@nixpkgs.nixlore.dev> <83788.rc400441001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83788#discussion_r400577476
X-GitHub-Login: ryneeverett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/vim-plugins/update.py b/pkgs/misc/vim-plugins/update.py
> @@ -488,25 +470,49 @@ def parse_args():
> [...]
> -def get_nixpkgs_repo() -> git.Repo:
> -    repo = git.Repo(NIXPKGS_PATH)
> -    if repo.is_dirty():
> -        raise Exception("Please stash your changes before updating.")
> -    return repo
> +class NixpkgsRepo:
> +    def __init__(self, allow_dirty: bool):
> +        self.allow_dirty: bool = allow_dirty

I wonder if you'd prefer a closure to a class. It would be more functional, achieve the same goal of `main` readability, and fix the semantic problem with `PluginUpdater`. The downside is that decorators themselves aren't necessarily all that readable...
