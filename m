From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] navit: add supports, xkdb, and many fixes
Date: Mon, 27 Aug 2018 10:09:54 +0000
Message-ID: <45657.rc212928183@nixpkgs.nixlore.dev>
In-Reply-To: <45657.rc212835315@nixpkgs.nixlore.dev>
References: <45657@nixpkgs.nixlore.dev> <45657.rc212835315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45657#discussion_r212928183
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/navit/CMakeLists.txt.patch b/pkgs/applications/misc/navit/CMakeLists.txt.patch
> @@ -0,0 +1,13 @@
> [...]
> +index 763f75b..defa74a 100755
> +--- a/CMakeLists.txt
> ++++ b/CMakeLists.txt
> +@@ -212,7 +212,7 @@ CHECK_INCLUDE_FILES(endian.h HAVE_ENDIAN_H)
> + CHECK_INCLUDE_FILES(stdint.h HAVE_STDINT_H)
> + CHECK_INCLUDE_FILES(byteswap.h HAVE_BYTESWAP_H)
> + CHECK_LIBRARY_EXISTS(gypsy gypsy_control_get_default "" GYPSY_FOUND)
> +-CHECK_INCLUDE_FILES(libspeechd.h HAVE_LIBSPEECHD)

I feel like navit should be able to handle upstream behaviour. Or maybe there is some configure option for libspeechd that tells it to make those symlinks.

However if making those links is a de-facto standard among distributions, we should do it too. And we should notify upstream of that standard so that they can include the links in future releases.
