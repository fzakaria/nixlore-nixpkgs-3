From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-dit: init at 0.1.0
Date: Fri, 24 Feb 2017 22:18:20 +0000
Message-ID: <23151.rc103045235@nixpkgs.nixlore.dev>
In-Reply-To: <23151.rc103012753@nixpkgs.nixlore.dev>
References: <23151@nixpkgs.nixlore.dev> <23151.rc103012753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23151#discussion_r103045235
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/git-and-tools/git-dit/default.nix b/pkgs/applications/version-management/git-and-tools/git-dit/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +  postPatch = ''
> +    # resolve binaries to the right path
> +    sed -e "s|exec git-dit-|exec $out/bin/git-dit-|" -i git-dit
> +
> +    # we change every git dit command to the local subcommand path
> +    # (git dit foo -> /nix/store/…-git-dit/bin/git-dit-foo)
> +    for script in git-dit-*; do
> +      sed -e "s|git dit |$out/bin/git-dit-|g" -i "$script"

Yeah, that’s a bug in the release.
It’s `for script in git-dit-*`, so `git-dit` isn’t in that loop.
