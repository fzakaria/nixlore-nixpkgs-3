From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mpv: fix lua library paths and clean up
Date: Tue, 27 Feb 2018 23:56:49 +0000
Message-ID: <35885.rc171106445@nixpkgs.nixlore.dev>
In-Reply-To: <35885.patch.ab59f0df8d6f@nixpkgs.nixlore.dev>
References: <35885@nixpkgs.nixlore.dev> <35885.patch.ab59f0df8d6f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35885#discussion_r171106445
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/mpv/default.nix b/pkgs/applications/video/mpv/default.nix
> @@ -1,7 +1,7 @@
>  { stdenv, fetchurl, fetchFromGitHub, fetchpatch, makeWrapper
>  , docutils, perl, pkgconfig, python3, which, ffmpeg
>  , freefont_ttf, freetype, libass, libpthreadstubs
> -, lua, lua5_sockets, libuchardet, libiconv ? null, darwin
> +, lua, luasocket, libuchardet, libiconv ? null, darwin
>  
>  , x11Support ? true,

`libpciaccess` is pulled by mesa, which is pulled by x11Support.
