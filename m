From: "ndowens" <ndowens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] brackets: 1.8 -> 1.9
Date: Sun, 09 Apr 2017 19:06:59 +0000
Message-ID: <24775.rc110550442@nixpkgs.nixlore.dev>
In-Reply-To: <24775.rc110550400@nixpkgs.nixlore.dev>
References: <24775@nixpkgs.nixlore.dev> <24775.rc110550400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24775#discussion_r110550442
X-GitHub-Login: ndowens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/brackets/default.nix b/pkgs/applications/editors/brackets/default.nix
> @@ -9,55 +11,56 @@ let
> [...]
> -  version = "1.8";
> -
> -  src = fetchurl {
> -    url = "https://github.com/adobe/brackets/releases/download/release-${version}/Brackets.Release.${version}.64-bit.deb";
> -    sha256 = "0b2k0vv1qwmsg1wckp71yrb86zp8zisskmzzvx9ir19bma9jzr42";
> -    name = "${name}.deb";
> -  };
> +  stdenv.mkDerivation rec {

Used G=gg in VIM to fix some indent issues I noticed. May be because I used with stdenv.lib at top; look nearly the same if you use split view
