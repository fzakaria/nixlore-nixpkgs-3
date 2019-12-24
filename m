From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.Babel: Fix use of glibcLocales, skip musl tests
Date: Tue, 24 Dec 2019 00:48:05 +0000
Message-ID: <75676.rc361034527@nixpkgs.nixlore.dev>
In-Reply-To: <75676.rc360678110@nixpkgs.nixlore.dev>
References: <75676@nixpkgs.nixlore.dev> <75676.rc360678110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75676#discussion_r361034527
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/Babel/default.nix b/pkgs/development/python-modules/Babel/default.nix
> @@ -22,6 +22,15 @@ buildPythonPackage rec {
> [...]
> +  # Without this, the build oddly fails on ofborg CI (but not on nh2's NixOS)
> +  # when Python M 3 is used.
> +  # Even more oddly, using `export LC_ALL="C.UTF-8"` (with quotes) makes it
> +  # fail as well.
> +  # See https://github.com/NixOS/nixpkgs/pull/75676#issuecomment-567289105
> +  preCheck = if isPy3k then null else ''
> +    export LC_ALL=C.UTF-8
> +  '';

I have no opinion on that; I wanted to express that "versions < 3" get this wrong, and `isPy27` seems more specific than that. But at the same time, is the only < 3 version available in nixpkgs and no 2.8 is supposed to be released, so it may as well be equivalent.

Whichever you think is better!
