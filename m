From: "ryneeverett" <ryneeverett@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] vimPlugins: Automate git commits when updating.
Date: Tue, 31 Mar 2020 16:15:29 +0000
Message-ID: <83788.rc401040977@nixpkgs.nixlore.dev>
In-Reply-To: <83788.rc400787604@nixpkgs.nixlore.dev>
References: <83788@nixpkgs.nixlore.dev> <83788.rc400787604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83788#discussion_r401040977
X-GitHub-Login: ryneeverett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/vim-plugins/update.py b/pkgs/misc/vim-plugins/update.py
> @@ -218,16 +220,17 @@ def get_current_plugins() -> List[Plugin]:
>  
>  
>  def prefetch_plugin(
> -    user: str, repo_name: str, alias: str, cache: "Cache"
> +    user: str, repo_name: str, alias: str, cache: "Cache" = None

For some reason mypy doesn't seem to care whether this is done for optional arguments but I'll go and make this change.
