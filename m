From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] CVE-2018-5146 updates (libvorbis & tremor)
Date: Sat, 17 Mar 2018 18:57:53 +0000
Message-ID: <37267.rc175266867@nixpkgs.nixlore.dev>
In-Reply-To: <37267.rc175266598@nixpkgs.nixlore.dev>
References: <37267@nixpkgs.nixlore.dev> <37267.rc175266598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37267#discussion_r175266867
X-GitHub-Login: ryantm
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

That's already getting covered by the hash for the version, so I think we should take it out.
