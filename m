From: "ryneeverett" <ryneeverett@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] vimPlugins: Automate git commits when updating.
Date: Mon, 30 Mar 2020 23:57:10 +0000
Message-ID: <83788.rc400563757@nixpkgs.nixlore.dev>
In-Reply-To: <83788.rc400430920@nixpkgs.nixlore.dev>
References: <83788@nixpkgs.nixlore.dev> <83788.rc400430920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83788#discussion_r400563757
X-GitHub-Login: ryneeverett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/vim-plugins/update.py b/pkgs/misc/vim-plugins/update.py
> @@ -477,13 +482,27 @@ def parse_args():
> [...]
> +    )
>  
>      return parser.parse_args()
>  
>  
> -def main() -> None:
> +def get_nixpkgs_repo() -> git.Repo:
> +    repo = git.Repo(NIXPKGS_PATH)

I would think if we used `ROOT` rather than `.` we could avoid the assumption that the current working directory is `vim-plugins`.
