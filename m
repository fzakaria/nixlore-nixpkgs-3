From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glibc: add NIX_LD_LIBRARY_PATH
Date: Sun, 05 Nov 2017 10:24:41 +0000
Message-ID: <31263.rc148953477@nixpkgs.nixlore.dev>
In-Reply-To: <31263.patch.f6c70d8eb24f@nixpkgs.nixlore.dev>
References: <31263@nixpkgs.nixlore.dev> <31263.patch.f6c70d8eb24f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31263#discussion_r148953477
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/glibc/NIX_LD_LIBRARY_PATH.patch b/pkgs/development/libraries/glibc/NIX_LD_LIBRARY_PATH.patch
> @@ -0,0 +1,47 @@
> [...]
> +diff -urNZ a/elf/rtld.c b/elf/rtld.c
> +--- a/elf/rtld.c	2017-02-05 15:28:43.000000000 +0000
> ++++ b/elf/rtld.c	2017-11-04 22:40:26.438866194 +0000
> +@@ -1170,9 +1170,31 @@
> +   DL_SYSDEP_OSCHECK (_dl_fatal_printf);
> + #endif
> +
> ++  char *nix_library_path = getenv ("NIX_LD_LIBRARY_PATH");

I doubt that you can call `getenv()` here without causing a security vulnerability in setuid programs but rather `secure_getenv` or something.
