From: "xokdvium" <xokdvium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/wrappers: Fix build for systems without PIE support (armv7l 32 bit)
Date: Sat, 26 Dec 2026 18:49:12 +0000
Message-ID: <607723.rc5062249090@nixpkgs.nixlore.dev>
In-Reply-To: <607723@nixpkgs.nixlore.dev>
References: <607723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607723#discussion_r5062249090
X-GitHub-Login: xokdvium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261226184912.eUOnEQ7LUtIFTiNyL4_CNYamNDaHES4E8SYj978GO_o@z>

> diff --git a/lib/systems/default.nix b/lib/systems/default.nix
> @@ -318,6 +318,17 @@ let
> [...]
> +        # own LINK_SPEC rather than using GNU_USER_TARGET_LINK_SPEC only ever
> +        # test `static`, so `-static-pie` passes neither `-Bstatic` nor
> +        # `--no-dynamic-linker` and the linker silently emits a *dynamically*
> +        # linked executable; non-ELF targets (MinGW, Cygwin) don't implement
> +        # `-static-pie` at all.  As with `hasSharedLibraries`, the toolchain
> +        # accepts the flag and produces a silently wrong build product instead
> +        # of failing, so this has to be known ahead of time.
> +        hasStaticPie = with final; isElf && !(isAarch32 || isMips || isSparc || isM68k);

Is this actually a property of the platform or just a deficiency only in the gcc toolchain for those platforms? E.g. clang driver seems to be able to do the right thing on 32 bit arm here https://github.com/llvm/llvm-project/blob/58e8b8ac625e2d8bc8d71319a56013c098575c20/clang/test/Driver/arm-toolchain.c#L169 (though I'm questioning a bit why it tests a freestanding configuration there).

Either way, shouldn't this be a property of the toolchain and not the platform?
