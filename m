From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pinentry: fix keyboard/pointer grabbing bugs
Date: Fri, 11 Aug 2017 20:04:13 +0000
Message-ID: <27917.rc132773176@nixpkgs.nixlore.dev>
In-Reply-To: <27917.patch.be9bcce9845d@nixpkgs.nixlore.dev>
References: <27917@nixpkgs.nixlore.dev> <27917.patch.be9bcce9845d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27917#discussion_r132773176
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/pinentry/default.nix b/pkgs/tools/security/pinentry/default.nix
> @@ -23,6 +23,9 @@ stdenv.mkDerivation rec {
>      substituteInPlace pinentry/pinentry-curses.c --replace ncursesw ncurses
>    '';
>  
> +  patches = [ ./0006-gtk2-Fix-a-problem-with-fvwm.patch
> +              ./0007-gtk2-When-X11-input-grabbing-fails-try-again-over-0..patch ];

Please use `fetchpatch` to download the patches from https://anonscm.debian.org/cgit/pkg-gnupg/pinentry.git/tree/debian/patches?h=debian/1.0.0-2.
