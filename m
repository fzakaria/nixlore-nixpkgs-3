From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] CVE-2018-5146 updates (libvorbis & tremor)
Date: Sun, 18 Mar 2018 08:51:25 +0000
Message-ID: <37267.rc175281607@nixpkgs.nixlore.dev>
In-Reply-To: <37267.rc175266598@nixpkgs.nixlore.dev>
References: <37267@nixpkgs.nixlore.dev> <37267.rc175266598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37267#discussion_r175281607
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/tremor/default.nix b/pkgs/development/libraries/tremor/default.nix
> @@ -1,12 +1,12 @@
> -{ stdenv, fetchsvn, autoreconfHook, pkgconfig, libogg }:
> +{ stdenv, fetchgit, autoreconfHook, pkgconfig, libogg }:
>  
>  stdenv.mkDerivation rec {
> -  name = "tremor-svn-${src.rev}";
> +  name = "tremor-git-${src.rev}";

Perhaps `tremor-2018-03-16`, so that versions get a correct ordering in future.  That by itself should seem like a non-release, and the name would be independent of VCS switches.
