From: "ryneeverett" <ryneeverett@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] vimPlugins: Automate git commits when updating.
Date: Tue, 31 Mar 2020 00:23:32 +0000
Message-ID: <83788.rc400571711@nixpkgs.nixlore.dev>
In-Reply-To: <83788.rc400443316@nixpkgs.nixlore.dev>
References: <83788@nixpkgs.nixlore.dev> <83788.rc400443316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83788#discussion_r400571711
X-GitHub-Login: ryneeverett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/vim-plugins/update.py b/pkgs/misc/vim-plugins/update.py
> @@ -488,25 +470,49 @@ def parse_args():
> [...]
> +
> +        if files_changed:
> +            print(f'committing to nixpkgs "vimPlugins: {message}"')
> +            self.repo.index.add(file_paths)
> +            self.repo.index.commit(f"vimPlugins: {message}")
> +            assert self.is_unexpectedly_dirty() is False
> +        else:
> +            print("no changes in working tree to commit")

it isn't an exception, it would just create a useless commit with no diff.
