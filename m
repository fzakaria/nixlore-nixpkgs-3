From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] e2fsprogs: fix w/musl, __GNUC_PREREQ is glibc-ism
Date: Tue, 28 Aug 2018 13:40:33 +0000
Message-ID: <45703.rc213317009@nixpkgs.nixlore.dev>
In-Reply-To: <45703.rc213303832@nixpkgs.nixlore.dev>
References: <45703@nixpkgs.nixlore.dev> <45703.rc213303832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45703#discussion_r213317009
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/e2fsprogs/default.nix b/pkgs/tools/filesystems/e2fsprogs/default.nix
> @@ -14,6 +14,11 @@ stdenv.mkDerivation rec {
>    nativeBuildInputs = [ pkgconfig texinfo ];
>    buildInputs = [ libuuid gettext ];
>  
> +  # Only use glibc's __GNUC_PREREQ(X,Y) (checks if compiler is gcc version >= X.Y) when using glibc
> +  # It's safe to use on non-gcc is glibc's features.h is being used.

Typo "is" -> "if"; dropping that line since not really useful.

What I was intending to say was that this is glibc-specific, not (glibc+gcc)-specific, despite checking for a gcc version number.  At least it will be defined to something, instead of failing to compile.

For "special reasons" clang defines macros claiming to be GCC 4.2, so this is all a bit confusing anyway :grin:.
