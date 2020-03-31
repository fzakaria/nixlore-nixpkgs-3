From: "ryneeverett" <ryneeverett@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] vimPlugins: Automate git commits when updating.
Date: Tue, 31 Mar 2020 00:21:29 +0000
Message-ID: <83788.rc400571114@nixpkgs.nixlore.dev>
In-Reply-To: <83788.rc400441001@nixpkgs.nixlore.dev>
References: <83788@nixpkgs.nixlore.dev> <83788.rc400441001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83788#discussion_r400571114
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

Yeah, I didn't really think you'd like it and this commit can be reverted if you like. My goal was to keep `main` as a short and readable description of the control flow by moving some state and implementation details out of it. Not a big deal either way.
