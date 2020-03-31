From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] vimPlugins: Automate git commits when updating.
Date: Tue, 31 Mar 2020 09:57:23 +0000
Message-ID: <83788.rc400787604@nixpkgs.nixlore.dev>
In-Reply-To: <83788.patch.0a2759483a69@nixpkgs.nixlore.dev>
References: <83788@nixpkgs.nixlore.dev> <83788.patch.0a2759483a69@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83788#discussion_r400787604
X-GitHub-Login: Mic92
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

Should this one not be catched by mypy?

```suggestion
    user: str, repo_name: str, alias: str, cache: "Optional[Cache]" = None
```
