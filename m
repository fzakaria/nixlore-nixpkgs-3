From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] cling: init at 0.7.0
Date: Fri, 05 Jul 2019 18:26:09 +0000
Message-ID: <64319.rc300767331@nixpkgs.nixlore.dev>
In-Reply-To: <64319.rc300563863@nixpkgs.nixlore.dev>
References: <64319@nixpkgs.nixlore.dev> <64319.rc300563863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64319#discussion_r300767331
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/misc/root/cling.nix b/pkgs/applications/science/misc/root/cling.nix
> @@ -0,0 +1,64 @@
> +{ stdenv, python, wget, fetchFromGitHub, libffi, cacert, git, cmake, llvm, ncurses, zlib, fetchgit, glibc, makeWrapper }:
> +
> +stdenv.mkDerivation rec {
> +  name = "cling";

Umm... I'm not sure that Cling has proper version numbers. The snapshots they provide at https://root.cern.ch/download/cling// just have names like `cling_2019-07-05_ubuntu18.tar.bz2`. I put `version = "2019-07-05";` unless anyone has a better idea
