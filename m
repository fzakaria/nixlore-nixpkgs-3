From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] boost-build: update to version 2016.03
Date: Tue, 27 Jun 2017 17:00:33 +0000
Message-ID: <26903.rc124334745@nixpkgs.nixlore.dev>
In-Reply-To: <26903.rc124333912@nixpkgs.nixlore.dev>
References: <26903@nixpkgs.nixlore.dev> <26903.rc124333912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26903#discussion_r124334745
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/boost-build/default.nix b/pkgs/development/tools/boost-build/default.nix
> @@ -1,11 +1,14 @@
> [...]
>  
>  stdenv.mkDerivation rec {
> -  name = "boost-build-2.0-m12";
> -
> -  src = fetchurl {
> -    url = "mirror://sourceforge/boost/${name}.tar.bz2";
> -    sha256 = "10sbbkx2752r4i1yshyp47nw29lyi1p34sy6hj7ivvnddiliayca";
> +  name = "boost-build-2.0-${version}";

I am a little bit confused about the version schema. This tags seems newer: https://github.com/boostorg/build/releases/tag/boost-1.64.0
Which version is preferred?
