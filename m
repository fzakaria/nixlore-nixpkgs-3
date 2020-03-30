From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] vimPlugins: Automate git commits when updating.
Date: Mon, 30 Mar 2020 19:26:18 +0000
Message-ID: <83788.rc400439345@nixpkgs.nixlore.dev>
In-Reply-To: <83788.patch.0a2759483a69@nixpkgs.nixlore.dev>
References: <83788@nixpkgs.nixlore.dev> <83788.patch.0a2759483a69@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83788#discussion_r400439345
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/vim-plugins/update.py b/pkgs/misc/vim-plugins/update.py
> @@ -442,19 +437,6 @@ def rewrite_input(input_file: Path, output_file: Path, redirects: dict):
> [...]
> -    generated expressions:
> -            ./update.py
> -    2. Commit {input_file} along with deprecations and generated expressions:
> -            git add {output_file} {input_file} {DEPRECATED}
> -            git commit -m "vimPlugins: Update redirects"
> -        """
> -        )
> -

If we're removing these instructions its even more reason to default to `--commit` (I'm reviewing the commits in order, in case some of my comments are resolved by future commits).
