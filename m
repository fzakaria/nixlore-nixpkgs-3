From: "ryneeverett" <ryneeverett@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] vimPlugins: Automate git commits when updating.
Date: Tue, 31 Mar 2020 16:12:06 +0000
Message-ID: <83788.rc401038667@nixpkgs.nixlore.dev>
In-Reply-To: <83788.rc400783465@nixpkgs.nixlore.dev>
References: <83788@nixpkgs.nixlore.dev> <83788.rc400783465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83788#discussion_r401038667
X-GitHub-Login: ryneeverett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/vim-plugins/update.py b/pkgs/misc/vim-plugins/update.py
> @@ -277,17 +285,17 @@ def check_results(
> [...]
>      name, repo = line.split("/")
>      try:
>          repo, alias = repo.split(" as ")
>          return (name, repo, alias.strip())
>      except ValueError:
>          # no alias defined
> -        return (name, repo.strip(), None)
> +        return (name, repo.strip(), "")

I believe it had something to do with mypy but it doesn't seem necessary any more. I'll try reverting it.
