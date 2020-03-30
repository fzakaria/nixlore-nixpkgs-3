From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] vimPlugins: Automate git commits when updating.
Date: Mon, 30 Mar 2020 19:37:40 +0000
Message-ID: <83788.rc400445597@nixpkgs.nixlore.dev>
In-Reply-To: <83788.patch.0a2759483a69@nixpkgs.nixlore.dev>
References: <83788@nixpkgs.nixlore.dev> <83788.patch.0a2759483a69@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83788#discussion_r400445597
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/vim-plugins/update.py b/pkgs/misc/vim-plugins/update.py
> @@ -450,6 +453,13 @@ def parse_args():
>              f"By default from {DEFAULT_IN} to {DEFAULT_OUT}"
>          )
>      )
> +    parser.add_argument(
> +        "--add",
> +        "-a",

I'd skip the short option here, since it shouldn't be a common operation and maybe we want to use `-a` for something else in the future. I don't feel very strongly about this though if you disagree.
