From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] (compilers): add version and pname
Date: Thu, 22 Aug 2019 19:35:47 +0000
Message-ID: <67284.rc316851002@nixpkgs.nixlore.dev>
In-Reply-To: <67284.patch.e158e113a6b7@nixpkgs.nixlore.dev>
References: <67284@nixpkgs.nixlore.dev> <67284.patch.e158e113a6b7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67284#discussion_r316851002
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/gcc/4.8/default.nix b/pkgs/development/compilers/gcc/4.8/default.nix
> @@ -167,6 +167,7 @@ assert x11Support -> (filter (x: x == null) ([ gtk2 libart_lgpl ] ++ xlibs)) ==
>  
>  stdenv.mkDerivation ({
>    name = crossNameAddon + "${name}${if stripped then "" else "-debug"}-${version}";

should be able to do this as well then for all of the gcc derivations
```suggestion
  pname = crossNameAddon + "${name}${if stripped then "" else "-debug"}";
```
