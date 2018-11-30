From: "eburimu" <eburimu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xfsprogs: fix cross compilation
Date: Fri, 30 Nov 2018 07:18:40 +0000
Message-ID: <51170.rc237765602@nixpkgs.nixlore.dev>
In-Reply-To: <51170.rc237333695@nixpkgs.nixlore.dev>
References: <51170@nixpkgs.nixlore.dev> <51170.rc237333695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51170#discussion_r237765602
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

@Ericson2314 Life sometimes plays tricks on us.
```
  9993 
  9994 [void@fermat:~/pi]$ nix-build '<nixpkgs>' -A libuuid
  9995 /nix/store/z9lqi01z7r9r3506pi5zf6giw8qp6n38-util-linux-2.32.1-bin
  9997 [void@fermat:~/pi]$ nix-build '<nixpkgs>' -A utillinux
  9998 /nix/store/3p7r50psz9aqbwl87bkb075dddl2n9wx-util-linux-2.32.1-bin
  9994 [void@fermat:~/pi]$ nix-build '<nixpkgs>' -A utillinux.dev
  9995 /nix/store/liv8vrfji3lxagfasybd5ncc2x3dyp0q-util-linux-2.32.1-dev
  9997 [void@fermat:~/pi]$ nix-build '<nixpkgs>' -A libuuid.dev
  9998 /nix/store/hkm3rwdra3l83b1swalphrwv18mgzpsi-util-linux-2.32.1-dev

```
