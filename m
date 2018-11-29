From: "eburimu" <eburimu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xfsprogs: fix cross compilation
Date: Thu, 29 Nov 2018 05:47:04 +0000
Message-ID: <51170.rc237359947@nixpkgs.nixlore.dev>
In-Reply-To: <51170.rc237333695@nixpkgs.nixlore.dev>
References: <51170@nixpkgs.nixlore.dev> <51170.rc237333695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51170#discussion_r237359947
X-GitHub-Login: eburimu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/xfsprogs/default.nix b/pkgs/tools/filesystems/xfsprogs/default.nix
> @@ -19,7 +20,8 @@ stdenv.mkDerivation rec {
> 
>    outputs = [ "bin" "dev" "out" "doc" ];
> 
> -  nativeBuildInputs = [ autoconf automake libtool gettext ];
> +  depsBuildBuild = [ buildPackages.stdenv.cc ];
> +  nativeBuildInputs = [ autoconf automake libtool gettext libuuid ];
>    propagatedBuildInputs = [ utillinux ]; # Dev headers include <uuid/uuid.h>

Perhaps its like below,
```
 23   depsBuildBuild = [ buildPackages.stdenv.cc ];
 24   nativeBuildInputs = [ autoconf automake libtool gettext libuuid.dev ];
 25   propagatedBuildInputs = [ utillinux ]; # Dev headers include <uuid/uuid.h>                                                                                                                                                               
 26   buildInputs = [ readline libuuid ];
```
How does it look?

I do get this when I only have libuuid in buildInputs:
```
  9986     [CC]     logitem.lo
  9987 In file included from ../include/xfs.h:37:0,
  9988                  from crc32.c:37:
  9989 ../include/xfs/linux.h:20:10: fatal error: uuid/uuid.h: No such file or directory
  9990  #include <uuid/uuid.h>
  9991           ^~~~~~~~~~~~~
  9992 compilation terminated.
```
(all binaries generatd are statically compld)
