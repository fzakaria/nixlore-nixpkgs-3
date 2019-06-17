From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libgit2: remove 0.26, default to 0.27
Date: Mon, 17 Jun 2019 09:49:48 +0000
Message-ID: <63294.rc294218261@nixpkgs.nixlore.dev>
In-Reply-To: <63294.rc294198719@nixpkgs.nixlore.dev>
References: <63294@nixpkgs.nixlore.dev> <63294.rc294198719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63294#discussion_r294218261
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/git2/default.nix b/pkgs/development/libraries/git2/default.nix
> @@ -1,18 +1,17 @@
> [...]
>  }:
>  
> -stdenv.mkDerivation (rec {
> +stdenv.mkDerivation rec {
> +  version = "0.27.8";
>    name = "libgit2-${version}";
> -  version = "0.26.6";
> -  # keep the version in sync with pythonPackages.pygit2 and libgit2-glib

I did `git rm default.nix` and `git mv 0.27.nix default.nix` but didn't notice that comment was only present in `default.nix`. I'll add that again. Thanks!
