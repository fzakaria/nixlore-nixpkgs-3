From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xquartz: fix build
Date: Sat, 12 May 2018 19:43:40 +0000
Message-ID: <40407.rc187781495@nixpkgs.nixlore.dev>
In-Reply-To: <40407.rc187781484@nixpkgs.nixlore.dev>
References: <40407@nixpkgs.nixlore.dev> <40407.rc187781484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40407#discussion_r187781495
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -12864,12 +12864,11 @@ with pkgs;
> [...]
>        dbus libuuid openssl gperf m4 libevdev tradcpp libinput mcpp makeWrapper autoreconfHook
> -      autoconf automake libtool mtdev pixman
> +      autoconf automake libtool mtdev pixman libGL libGLU
>        cairo epoxy;
>      inherit (buildPackages) pkgconfig xmlto asciidoc flex bison;
>      inherit (darwin) apple_sdk cf-private libobjc;
>      bootstrap_cmds = if stdenv.isDarwin then darwin.bootstrap_cmds else null;
> -    mesa = libGL;

I know and have a fix; I'm just looking at other things in the meantime.
