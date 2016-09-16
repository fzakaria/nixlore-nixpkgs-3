From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] systemtap: init at 51b7ca
Date: Fri, 16 Sep 2016 20:29:12 +0000
Message-ID: <18658.rc79245324@nixpkgs.nixlore.dev>
In-Reply-To: <18658.rc79232457@nixpkgs.nixlore.dev>
References: <18658@nixpkgs.nixlore.dev> <18658.rc79232457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18658#discussion_r79245324
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/profiling/systemtap/default.nix b/pkgs/development/tools/profiling/systemtap/default.nix
> @@ -0,0 +1,56 @@
> +{ fetchurl, linuxPackages, makeWrapper, runCommand, fetchgit
> +, elfutils, pkgconfig, gettext, stow, gnumake }:
> +let
> +  ## fetchgit info
> +  url = git://sourceware.org/git/systemtap.git;

I see, there is https://gitlab.com/fche/systemtap.git
it's not as up-to-date as the `git:` uri, that might not matter much for packaging, though

do we prefer `https` because of firewalls?
