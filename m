From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] clang-stdenv: move libstdcxxHook to cc-wrapper
Date: Mon, 11 Sep 2017 19:13:09 +0000
Message-ID: <29246.rc138164234@nixpkgs.nixlore.dev>
In-Reply-To: <29246.rc138163084@nixpkgs.nixlore.dev>
References: <29246@nixpkgs.nixlore.dev> <29246.rc138163084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29246#discussion_r138164234
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/3.7/default.nix b/pkgs/development/compilers/llvm/3.7/default.nix
> @@ -22,20 +25,35 @@ let
> [...]
> +      /* FIXME is this right? */
> +      inherit (stdenv.cc) libc nativeTools nativeLibc;
> +      extraPackages = [ libstdcxxHook ];
> +    };
>  
>      libcxxClang = ccWrapperFun {
>        cc = self.clang-unwrapped;
> -      isClang = true;

Yeah, it's not necessary.
