From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] vimPlugins: Automate git commits when updating.
Date: Mon, 30 Mar 2020 19:20:27 +0000
Message-ID: <83788.rc400435886@nixpkgs.nixlore.dev>
In-Reply-To: <83788.patch.0a2759483a69@nixpkgs.nixlore.dev>
References: <83788@nixpkgs.nixlore.dev> <83788.patch.0a2759483a69@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83788#discussion_r400435886
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/vim.section.md b/doc/languages-frameworks/vim.section.md
> @@ -263,7 +263,7 @@ Sometimes plugins require an override that must be changed when the plugin is up
>  
>  To add a new plugin:
>  
> -  1. run `./update.py` and create a commit named "vimPlugins: Update",
> +  1. run `./update.py --commit`,

Similar to the discussion in #83119, I think we should just do this by default. We could keep a `--no-commit` flag, but I don't think its necessary.
