From: "endgame" <endgame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] edbrowse: Fix compilation against newer libcurl
Date: Sat, 05 Jan 2019 03:40:02 +0000
Message-ID: <53429.rc245465436@nixpkgs.nixlore.dev>
In-Reply-To: <53429.rc245461591@nixpkgs.nixlore.dev>
References: <53429@nixpkgs.nixlore.dev> <53429.rc245461591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53429#discussion_r245465436
X-GitHub-Login: endgame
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

Fixed.
