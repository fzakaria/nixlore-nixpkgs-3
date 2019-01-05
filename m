From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] edbrowse: Fix compilation against newer libcurl
Date: Sat, 05 Jan 2019 01:42:41 +0000
Message-ID: <53429.rc245461591@nixpkgs.nixlore.dev>
In-Reply-To: <53429.patch.53964dce7f23@nixpkgs.nixlore.dev>
References: <53429@nixpkgs.nixlore.dev> <53429.patch.53964dce7f23@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53429#discussion_r245461591
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/edbrowse/default.nix b/pkgs/applications/editors/edbrowse/default.nix
> @@ -2,7 +2,12 @@
> [...]
>    name = "edbrowse-${version}";
> -  version = "3.7.4";
> +  # Until edbrowse has a release containing
> +  # https://github.com/CMB/edbrowse/commit/5d2b9e21fdf019f461ebe62738d615428d5db963
> +  # we won't be able to link against the libcurl in nixpkgs.
> +  # Once that happens, revert to using tarballs.
> +  gitrev = "c32fdb0c12a16fc031fdfbf8171f8543b3b12e5a";
> +  version = "git-${stdenv.lib.substring 0 7 gitrev}";

`version` should be in the format of `unstable-YYYY-MM-DD`
> https://nixos.org/nixpkgs/manual/#sec-package-naming
> If a package is not a release but a commit from a repository, then the version part of the name must be the date of that (fetched) commit. The date must be in "YYYY-MM-DD" format. Also append "unstable" to the name - e.g., "pkgname-unstable-2014-09-23"
