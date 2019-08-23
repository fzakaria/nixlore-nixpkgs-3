From: "gloaming" <gloaming@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] (compilers): add version and pname
Date: Fri, 23 Aug 2019 09:53:16 +0000
Message-ID: <67284.rc317059704@nixpkgs.nixlore.dev>
In-Reply-To: <67284.rc316851002@nixpkgs.nixlore.dev>
References: <67284@nixpkgs.nixlore.dev> <67284.rc316851002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67284#discussion_r317059704
X-GitHub-Login: gloaming
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/gcc/4.8/default.nix b/pkgs/development/compilers/gcc/4.8/default.nix
> @@ -167,6 +167,7 @@ assert x11Support -> (filter (x: x == null) ([ gtk2 libart_lgpl ] ++ xlibs)) ==
>  
>  stdenv.mkDerivation ({
>    name = crossNameAddon + "${name}${if stripped then "" else "-debug"}-${version}";

@oxij I see you moved the `crossNameAddon` to the start for the earlier versions. Are you aware of any reason I shouldn't change it for the later ones also?

cc @Synthetica9 @rardiol
