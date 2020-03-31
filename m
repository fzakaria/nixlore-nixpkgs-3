From: "ryneeverett" <ryneeverett@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] vimPlugins: Automate git commits when updating.
Date: Tue, 31 Mar 2020 04:32:05 +0000
Message-ID: <83788.rc400637038@nixpkgs.nixlore.dev>
In-Reply-To: <83788.rc400441001@nixpkgs.nixlore.dev>
References: <83788@nixpkgs.nixlore.dev> <83788.rc400441001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83788#discussion_r400637038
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

Oh sorry, those comments were directed towards your comment on `PluginUpdater` which I've now removed in favor of a closure. This one I agree on.
