From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pcap: Add missing include, fix w/musl
Date: Wed, 19 Dec 2018 18:57:44 +0000
Message-ID: <52533.rc243035724@nixpkgs.nixlore.dev>
In-Reply-To: <52533.rc243021199@nixpkgs.nixlore.dev>
References: <52533@nixpkgs.nixlore.dev> <52533.rc243021199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52533#discussion_r243035724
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

Didn't know there was a PR, found fix in void and figured local sed was clearer than patch from void for this; using upstream patch and mentioning PR is definitely the way to go.  Good calls!
