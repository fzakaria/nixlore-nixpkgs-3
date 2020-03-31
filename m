From: "ryneeverett" <ryneeverett@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] vimPlugins: Automate git commits when updating.
Date: Tue, 31 Mar 2020 00:00:41 +0000
Message-ID: <83788.rc400564904@nixpkgs.nixlore.dev>
In-Reply-To: <83788.rc400434279@nixpkgs.nixlore.dev>
References: <83788@nixpkgs.nixlore.dev> <83788.rc400434279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83788#discussion_r400564904
X-GitHub-Login: ryneeverett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/vim-plugins/update.py b/pkgs/misc/vim-plugins/update.py
> @@ -477,13 +482,27 @@ def parse_args():
> [...]
> +def get_nixpkgs_repo() -> git.Repo:
> +    repo = git.Repo(NIXPKGS_PATH)
> +    if repo.is_dirty():
> +        raise Exception("Please stash your changes before updating.")
> +    return repo
> +
>  
> +def main() -> None:

No idea, but I didn't intentionally make this change so I'll revert it. This is my first experience with mypy and I must say it's been great and saved a lot of time.
