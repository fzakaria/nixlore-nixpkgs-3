From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] vimPlugins: Automate git commits when updating.
Date: Tue, 31 Mar 2020 09:34:39 +0000
Message-ID: <83788.rc400773360@nixpkgs.nixlore.dev>
In-Reply-To: <83788.rc400440314@nixpkgs.nixlore.dev>
References: <83788@nixpkgs.nixlore.dev> <83788.rc400440314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83788#discussion_r400773360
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

> My thinking here is that there's almost no good reason to have a dirty tree when running this script

Well, almost. You have already identified at least one good reason, which is developing the infrastructure ;)

> and the most likely scenario is that you're not ready to run the script. Now that we're automatically committing, people should really create a fresh branch off of master before running.

Is there a good reason to forbid a dirty tree as long as the files we're touching are clean? The commit will end up the same either way.

> In fact, I'm tempted to be even less permissive and raise an exception if the current branch isn't up to date with `master`.

I wouldn't do that. Just to give one example: Its often not a bad idea to base your work on nixos-unstable or nixpkgs-unstable instead to speed up testing. What would we gain by adding that restriction?
