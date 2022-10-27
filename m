From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] FreeBSD packages: Init at 13.1
Date: Thu, 27 Oct 2022 14:45:22 +0000
Message-ID: <82131.rc1006975649@nixpkgs.nixlore.dev>
In-Reply-To: <82131.rc1006961492@nixpkgs.nixlore.dev>
References: <82131@nixpkgs.nixlore.dev> <82131.rc1006961492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82131#discussion_r1006975649
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/12/compiler-rt/default.nix b/pkgs/development/compilers/llvm/12/compiler-rt/default.nix
> @@ -91,6 +93,8 @@ stdenv.mkDerivation {
>      ln -s $out/lib/*/clang_rt.crtend-*.o $out/lib/crtend.o
>      ln -s $out/lib/*/clang_rt.crtbegin_shared-*.o $out/lib/crtbeginS.o
>      ln -s $out/lib/*/clang_rt.crtend_shared-*.o $out/lib/crtendS.o
> +  '' + lib.optionalString (doFakeLibgcc) ''
> +    ln -s $out/lib/freebsd/libclang_rt.builtins-*.a $out/lib/libgcc.a

It is just used for FreeBSD right now. I wish we didn't have to do this but the FreeBSD Clang frontend just has these sorts of things hard-coded because that's how FreeBSD currently bootstrap things.

The larger issue is the "OS" field of the target name really has nebulous meaning (is it the syscall ABI, the libc ABI, something more? etc.) and so we get these postels law gone wrong situations of people hacking in ad-hoc special cases to get things working that just cause extra headache for something like Nixpkgs where we rather do all the combinations as uniformly as possible.
