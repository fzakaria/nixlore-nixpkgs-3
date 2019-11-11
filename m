From: "saschagrunert" <saschagrunert@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] slirp4netns: 0.3.0 -> 0.4.2
Date: Mon, 11 Nov 2019 07:59:13 +0000
Message-ID: <67692.rc344592392@nixpkgs.nixlore.dev>
In-Reply-To: <67692.rc344452100@nixpkgs.nixlore.dev>
References: <67692@nixpkgs.nixlore.dev> <67692.rc344452100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67692#discussion_r344592392
X-GitHub-Login: saschagrunert
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/slirp4netns/default.nix b/pkgs/tools/networking/slirp4netns/default.nix
> @@ -1,27 +1,27 @@
> -{ stdenv, fetchFromGitHub, autoreconfHook, pkgconfig, glib }:
> +{ stdenv, fetchFromGitHub, autoreconfHook, pkgconfig, glib, libcap, libseccomp }:
>  
>  stdenv.mkDerivation rec {
> -  pname = "slirp4netns";
> -  version = "0.3.0";
> +  name = "slirp4netns-${version}";
> +  version = "0.4.1";

Yes, fixed that.
