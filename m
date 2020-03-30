From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] vimPlugins: Automate git commits when updating.
Date: Mon, 30 Mar 2020 19:42:23 +0000
Message-ID: <83788.rc400448066@nixpkgs.nixlore.dev>
In-Reply-To: <83788.patch.0a2759483a69@nixpkgs.nixlore.dev>
References: <83788@nixpkgs.nixlore.dev> <83788.patch.0a2759483a69@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83788#discussion_r400448066
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/vim-plugins/update.py b/pkgs/misc/vim-plugins/update.py
> @@ -532,22 +536,35 @@ def update_plugins(input_file: str, outfile: str, cache: Cache) -> Dict:
> [...]
>      if args.commit:
> -        nixpkgs_repo.commit("Update", [args.outfile])
> +        nixpkgs_repo.commit("vimPlugins: Update", [args.outfile])
>          if redirects:
>              update_plugins(args.input_file, args.outfile, cache)
>              nixpkgs_repo.commit(
> -                "Update redirects", [args.outfile, args.input_file, DEPRECATED]
> +                "vimPlugins: Update redirects",

Something more explicit might be nice here, such as `resolve github repository redirects`.
