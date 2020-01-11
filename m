From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.Babel: Fix use of glibcLocales, skip musl tests
Date: Sat, 11 Jan 2020 22:24:04 +0000
Message-ID: <75676.rc365545211@nixpkgs.nixlore.dev>
In-Reply-To: <75676.rc360678110@nixpkgs.nixlore.dev>
References: <75676@nixpkgs.nixlore.dev> <75676.rc360678110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75676#discussion_r365545211
X-GitHub-Login: jonringer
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

I don't have a strong opinion either
