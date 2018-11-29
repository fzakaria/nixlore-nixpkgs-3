From: "eburimu" <eburimu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xfsprogs: fix cross compilation
Date: Thu, 29 Nov 2018 22:16:25 +0000
Message-ID: <51170.rc237680156@nixpkgs.nixlore.dev>
In-Reply-To: <51170.rc237333695@nixpkgs.nixlore.dev>
References: <51170@nixpkgs.nixlore.dev> <51170.rc237333695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51170#discussion_r237680156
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

Hey @Ericson2314,

OK, lets run down the questions one by one, I'd like to see how you handle the details.
1. When I try the following:
```
 24   nativeBuildInputs = [ autoconf automake libtool gettext libuuid ];
 25   #propagatedBuildInputs = [ utillinux ]; # Dev headers include <uuid/uuid.h>                 
```
I get,
```
  9990 checking for sys/uuid.h... no
  9991 checking uuid/uuid.h usability... no
  9992 checking uuid/uuid.h presence... no
  9993 checking for uuid/uuid.h... no
  9994 
  9995 FATAL ERROR: could not find a valid UUID header.
  9996 Install the Universally Unique Identifiers development package.
  9997 builder for '/nix/store/p5wi6m6ysms7j5b6mxq5017hcsx6mydn-xfsprogs-4.14.0-armv7l-unknown-linux-gnueabihf.drv' failed with exit code 1
  9998 error: build of '/nix/store/p5wi6m6ysms7j5b6mxq5017hcsx6mydn-xfsprogs-4.14.0-armv7l-unknown-linux-gnueabihf.drv' failed

```
It seems utillinux provides the headers instead of libuuid. (strange)

2. I don't have any packages that depends on this one to try whether utillinux is really propagated or not so, please let me know.

3. To see any references, I did
```
 23   depsBuildBuild = [ buildPackages.stdenv.cc ];
 24   nativeBuildInputs = [ autoconf automake libtool gettext libuuid ];
 25   propagatedBuildInputs = [ utillinux ]; # Dev headers include <uuid/uuid.h>                                                                                                                                                               
 26   buildInputs = [ readline ];
 27   disallowedReferences = [ autoconf automake libtool gettext libuuid  utillinux ];
```
and it passed. If stdenv does not magically removes them, there are no references in the output.

4. I have no info on that I'm afraid.

best.
