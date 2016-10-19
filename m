From: "jonafato" <jonafato@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Rename keepassx2-http to keepassx-reboot
Date: Wed, 19 Oct 2016 01:04:31 +0000
Message-ID: <19638.rc83981821@nixpkgs.nixlore.dev>
In-Reply-To: <19638.rc83793753@nixpkgs.nixlore.dev>
References: <19638@nixpkgs.nixlore.dev> <19638.rc83793753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19638#discussion_r83981821
X-GitHub-Login: jonafato
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/keepassx/reboot.nix b/pkgs/applications/misc/keepassx/reboot.nix
> @@ -1,23 +1,23 @@
>  { stdenv, fetchFromGitHub, cmake, libgcrypt, qt5, zlib, libmicrohttpd, libXtst }:
>  
>  stdenv.mkDerivation rec {
> -  name = "keepassx2-http-unstable-${version}";
> -  version = "2016-05-27";
> +  name = "keepassx-reboot-${version}";
> +  version = "2.0.3-http";

@RamKromberg I've updated the commit to just use `2.0.3` as the version and `${version}-http` for the current tag. This should account for new tags that will likely drop the `-http` suffix.
