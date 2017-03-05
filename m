From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sharutils: 4.11.1 -> 4.15.2
Date: Sun, 05 Mar 2017 16:27:05 +0000
Message-ID: <23463.rc104316823@nixpkgs.nixlore.dev>
In-Reply-To: <23463.patch.62a3b00ad382@nixpkgs.nixlore.dev>
References: <23463@nixpkgs.nixlore.dev> <23463.patch.62a3b00ad382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23463#discussion_r104316823
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/archivers/sharutils/default.nix b/pkgs/tools/archivers/sharutils/default.nix
> @@ -1,31 +1,22 @@
> [...]
> -  preConfigure = ''
> -     # Fix for building on Glibc 2.16.  Won't be needed once the
> -     # gnulib in sharutils is updated.
> -     sed -i ${stdenv.lib.optionalString (stdenv.isOpenBSD && stdenv.cc.nativeTools) "''"} '/gets is a security hole/d' lib/stdio.in.h
> -  '';
> -
> -  # GNU Gettext is needed on non-GNU platforms.
> -  buildInputs = [ gettext coreutils ];

Is that needed for darwin?
