From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pcap: Add missing include, fix w/musl
Date: Sun, 30 Dec 2018 23:22:01 +0000
Message-ID: <52533.rc244547947@nixpkgs.nixlore.dev>
In-Reply-To: <52533.rc243021199@nixpkgs.nixlore.dev>
References: <52533@nixpkgs.nixlore.dev> <52533.rc243021199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52533#discussion_r244547947
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libpcap/default.nix b/pkgs/development/libraries/libpcap/default.nix
> @@ -25,6 +25,8 @@ stdenv.mkDerivation rec {
> 
>    prePatch = stdenv.lib.optionalString stdenv.isDarwin ''
>      substituteInPlace configure --replace " -arch i386" ""
> +  '' + ''
> +    sed -i '1i#include <limits.h>' pcap-usb-linux.c

Sorry for delay, updated as requested!

FWIW also dropped the `preInstall` which appears to have been a workaround for a build system bug upstream has fixed (who knows when).
