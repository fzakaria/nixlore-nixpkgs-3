From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] earlyoom: fix version number
Date: Mon, 10 Sep 2018 12:24:44 +0000
Message-ID: <46481.rc216301080@nixpkgs.nixlore.dev>
In-Reply-To: <46481.patch.1d3a5a413f83@nixpkgs.nixlore.dev>
References: <46481@nixpkgs.nixlore.dev> <46481.patch.1d3a5a413f83@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46481#discussion_r216301080
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/earlyoom/default.nix b/pkgs/os-specific/linux/earlyoom/default.nix
> @@ -1,19 +1,19 @@
>  { lib, stdenv, fetchFromGitHub }:
>  
>  stdenv.mkDerivation rec {
> -  name = "earlyoom-${version}";
> -  version = "0.11";
> +  name = "earlyoom-${VERSION}";
> +  # This environment variable is read by make to set the build version.
> +  VERSION = "0.11";

There is also a new release, the ryantm bot might pick it up eventually now that `rev` is also set properly.
