From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_Update_surf_(2017-03-28_=E2=86=92_2019-02-08)?=
Date: Sat, 14 Mar 2020 03:37:04 +0000
Message-ID: <76400.rc392553084@nixpkgs.nixlore.dev>
In-Reply-To: <76400.patch.c4aa97097bb4@nixpkgs.nixlore.dev>
References: <76400@nixpkgs.nixlore.dev> <76400.patch.c4aa97097bb4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76400#discussion_r392553084
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/surf/default.nix b/pkgs/applications/networking/browsers/surf/default.nix
> @@ -1,21 +1,20 @@
> [...]
>  stdenv.mkDerivation rec {
>    pname = "surf";
> -  version = "2.0";
>  
> -  src = fetchurl {
> -    url = "https://dl.suckless.org/surf/surf-${version}.tar.gz";
> -    sha256 = "07cmajyafljigy10d21kkyvv5jf3hxkx06pz3rwwk3y3c9x4rvps";
> +  src = fetchGit {

This should use fetchgit (lowercase).
