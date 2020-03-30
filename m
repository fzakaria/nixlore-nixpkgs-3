From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] vimPlugins: Automate git commits when updating.
Date: Mon, 30 Mar 2020 19:27:57 +0000
Message-ID: <83788.rc400440314@nixpkgs.nixlore.dev>
In-Reply-To: <83788.patch.0a2759483a69@nixpkgs.nixlore.dev>
References: <83788@nixpkgs.nixlore.dev> <83788.patch.0a2759483a69@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83788#discussion_r400440314
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/vim-plugins/update.py b/pkgs/misc/vim-plugins/update.py
> @@ -488,25 +470,49 @@ def parse_args():
> [...]
> +        "--allow-dirty",
> +        dest="allow_dirty",
> +        action="store_true",
> +        help=(
> +            "Allow commit to continue even if state is unexpectedly dirty. "
> +            "This is only helpful when developing vimPlugins infrastructure."
> +        ),
> +    )

This doesn't add much complexity, so I'm fine with keeping it. At the same time it would be nicer to check only the relevant files for "dirt", which would make this unnecessary. If you don't want to implement that, that's fine as well.
