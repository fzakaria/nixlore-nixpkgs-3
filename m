From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xfsprogs: fix cross compilation
Date: Thu, 29 Nov 2018 02:22:18 +0000
Message-ID: <51170.rc237333695@nixpkgs.nixlore.dev>
In-Reply-To: <51170.patch.0b695faa07c8@nixpkgs.nixlore.dev>
References: <51170@nixpkgs.nixlore.dev> <51170.patch.0b695faa07c8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51170#discussion_r237333695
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

is libuuid a run-time or build-time dep? This comment implies runtime to me, unless downstream is suppose to compiler whatever uses `<uuid/uuid.h>` at build time.
