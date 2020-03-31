From: "ryneeverett" <ryneeverett@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] vimPlugins: Automate git commits when updating.
Date: Tue, 31 Mar 2020 04:12:36 +0000
Message-ID: <83788.rc400632410@nixpkgs.nixlore.dev>
In-Reply-To: <83788.rc400440314@nixpkgs.nixlore.dev>
References: <83788@nixpkgs.nixlore.dev> <83788.rc400440314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83788#discussion_r400632410
X-GitHub-Login: ryneeverett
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

I'm wondering if the added safety checks make this argument inappropriately named. Perhaps `--develop`or `--force` to take off the safety harness.
