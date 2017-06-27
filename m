From: "ivan-tkatchev" <ivan-tkatchev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] boost-build: update to version 2016.03
Date: Tue, 27 Jun 2017 17:09:06 +0000
Message-ID: <26903.rc124336759@nixpkgs.nixlore.dev>
In-Reply-To: <26903.rc124333912@nixpkgs.nixlore.dev>
References: <26903@nixpkgs.nixlore.dev> <26903.rc124333912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26903#discussion_r124336759
X-GitHub-Login: ivan-tkatchev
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

Yes, the "2.0" can be probably dropped, even though it's not really a version number, it's the name of the project after a refactoring effort.

Boost Build releases are not tied to Boost releases, I'm not sure why they have Boost version tags in the repo, but it's probably not a good idea to use them when  Boost Build isn't being bundled with Boost itself.
