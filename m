From: "ryneeverett" <ryneeverett@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] vimPlugins: Automate git commits when updating.
Date: Tue, 31 Mar 2020 00:14:35 +0000
Message-ID: <83788.rc400569122@nixpkgs.nixlore.dev>
In-Reply-To: <83788.rc400440314@nixpkgs.nixlore.dev>
References: <83788@nixpkgs.nixlore.dev> <83788.rc400440314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83788#discussion_r400569122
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

My thinking here is that there's almost no good reason to have a dirty tree when running this script and the most likely scenario is that you're not ready to run the script. Now that we're automatically committing, people should really create a fresh branch off of master before running. In fact, I'm tempted to be even less permissive and raise an exception if the current branch isn't up to date with `master`.
