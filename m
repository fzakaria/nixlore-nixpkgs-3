From: "kevincox" <kevincox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vndr: init at 20161110-cf8678f
Date: Thu, 10 Nov 2016 20:59:41 +0000
Message-ID: <20318.rc87484291@nixpkgs.nixlore.dev>
In-Reply-To: <20318.patch.f4bed1e06ebf@nixpkgs.nixlore.dev>
References: <20318@nixpkgs.nixlore.dev> <20318.patch.f4bed1e06ebf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20318#discussion_r87484291
X-GitHub-Login: kevincox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/vndr/default.nix b/pkgs/development/tools/vndr/default.nix
> @@ -0,0 +1,22 @@
> +{ stdenv, lib, buildGoPackage, fetchgit }:
> +
> +buildGoPackage rec {
> +  name = "vndr-${version}";
> +  version = "20161110-${stdenv.lib.strings.substring 0 7 rev}";

I think you can use `lib.substring` here.
