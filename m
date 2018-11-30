From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xfsprogs: fix cross compilation
Date: Fri, 30 Nov 2018 01:43:40 +0000
Message-ID: <51170.rc237721951@nixpkgs.nixlore.dev>
In-Reply-To: <51170.rc237333695@nixpkgs.nixlore.dev>
References: <51170@nixpkgs.nixlore.dev> <51170.rc237333695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51170#discussion_r237721951
X-GitHub-Login: Ericson2314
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

```diff
diff --git a/pkgs/tools/filesystems/xfsprogs/default.nix b/pkgs/tools/filesystems/xfsprogs/default.nix
index 569d9b9491e..38d406a5a68 100644
--- a/pkgs/tools/filesystems/xfsprogs/default.nix
+++ b/pkgs/tools/filesystems/xfsprogs/default.nix
@@ -22,7 +22,7 @@ stdenv.mkDerivation rec {
 
   depsBuildBuild = [ buildPackages.stdenv.cc ];
   nativeBuildInputs = [ autoconf automake libtool gettext libuuid ];
-  propagatedBuildInputs = [ utillinux ]; # Dev headers include <uuid/uuid.h>
+  propagatedBuildInputs = [ libuuid ]; # Dev headers include <uuid/uuid.h>
   buildInputs = [ readline ];
 
   enableParallelBuilding = true;
```
should work fine in other words. The question then is just are both `libuuid`s needed, or is the configure script wrong.
