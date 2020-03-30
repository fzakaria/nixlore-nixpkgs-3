From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] vimPlugins: Automate git commits when updating.
Date: Mon, 30 Mar 2020 19:18:44 +0000
Message-ID: <83788.rc400434279@nixpkgs.nixlore.dev>
In-Reply-To: <83788.patch.0a2759483a69@nixpkgs.nixlore.dev>
References: <83788@nixpkgs.nixlore.dev> <83788.patch.0a2759483a69@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83788#discussion_r400434279
X-GitHub-Login: timokau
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

Is this type annotation necessary? Or is it common practice? I don't have much experience with mypy.
