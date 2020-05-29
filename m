From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix GCC compilation on MacOS 10.15
Date: Fri, 29 May 2020 03:03:01 +0000
Message-ID: <82921.rc432230960@nixpkgs.nixlore.dev>
In-Reply-To: <82921.rc395164914@nixpkgs.nixlore.dev>
References: <82921@nixpkgs.nixlore.dev> <82921.rc395164914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82921#discussion_r432230960
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/gcc/common/pre-configure.nix b/pkgs/development/compilers/gcc/common/pre-configure.nix
> @@ -10,3 +10,35 @@ lib.optionalString (hostPlatform.isSunOS && hostPlatform.is64bit) ''
> [...]
> +# NOTE 2020/3/18: This environment variable prevents configure scripts from
> +# detecting the presence of aligned_alloc on Darwin.  There are many facts that
> +# collectively make this fix necessary:
> +#  - Nix uses a fixed set of standard library headers on all MacOS systems,
> +#    regardless of their actual version.  (Nix uses version 10.12 headers.)
> +#  - Nix uses the native standard library binaries for the build system.  That
> +#    means the standard library binaries may not exactly match the standard
> +#    library headers.

I guess, a slightly more robust way to address this impurity would be to come up with a common list of symbols for libsystem_malloc and plug it into the https://github.com/NixOS/nixpkgs/blob/master/pkgs/os-specific/darwin/apple-source-releases/Libsystem/default.nix . A while I made a tool for doing this using travis https://github.com/veprbl/libsystem_symbol_list , it may come useful.
