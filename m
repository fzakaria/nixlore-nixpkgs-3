From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] vimPlugins: Automate git commits when updating.
Date: Tue, 31 Mar 2020 18:17:23 +0000
Message-ID: <83788.rc401118196@nixpkgs.nixlore.dev>
In-Reply-To: <83788.patch.0a2759483a69@nixpkgs.nixlore.dev>
References: <83788@nixpkgs.nixlore.dev> <83788.patch.0a2759483a69@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83788#discussion_r401118196
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/vim-plugins/update.py b/pkgs/misc/vim-plugins/update.py
> @@ -485,30 +487,100 @@ def parse_args():
> [...]
> -    current_plugins = get_current_plugins()
> -    cache = Cache(current_plugins)
> +    if not allow_dirty and (
> +        repo.head.ref == repo.heads.master
> +        or repo.head.commit != repo.heads.master.commit
> +    ):
> +        raise Exception(
> +            "Please create a new branch based off master before running " "this tool."

`black` probably dis something funny here.
