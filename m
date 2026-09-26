From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] mlibc: init at 7.0.0
Date: Sat, 26 Sep 2026 18:56:45 +0000
Message-ID: <371092.rc4112405810@nixpkgs.nixlore.dev>
In-Reply-To: <371092.patch.86ed5ad8fa13@nixpkgs.nixlore.dev>
References: <371092@nixpkgs.nixlore.dev> <371092.patch.86ed5ad8fa13@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371092#discussion_r4112405810
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260926185645.ZhJa0xIu-Fy5QUohzDahzSTmsTS4Gu4aYG9jNc0rF7E@z>

> diff --git a/pkgs/development/compilers/gcc/patches/add-mlibc-libc.patch b/pkgs/development/compilers/gcc/patches/add-mlibc-libc.patch
> @@ -0,0 +1,124 @@
> [...]
> + #else
> + #error "Unsupported DEFAULT_LIBC"
> + #endif /* DEFAULT_LIBC */
> +@@ -100,18 +108,23 @@ see the files COPYING3 and COPYING.RUNTIME respectively.  If not, see
> + #define MUSL_DYNAMIC_LINKER64 "/dev/null"
> + #define MUSL_DYNAMIC_LINKERX32 "/dev/null"
> +
> ++#define MLIBC_DYNAMIC_LINKER "/usr/lib/ld-linux-mlibc.so"

The package installs only `$out/lib/ld.so` so when built GCC we have nonexistent `/usr/lib/ld-linux-mlibc.so`.
