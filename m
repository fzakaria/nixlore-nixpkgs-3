From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc: add gccStdenv for darwin
Date: Thu, 07 Sep 2017 17:55:39 +0000
Message-ID: <28889.rc137611364@nixpkgs.nixlore.dev>
In-Reply-To: <28889.rc136845974@nixpkgs.nixlore.dev>
References: <28889@nixpkgs.nixlore.dev> <28889.rc136845974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28889#discussion_r137611364
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -5322,6 +5322,13 @@ with pkgs;
>    gcc = gcc6;
>    gcc-unwrapped = gcc.cc;
>  
> +  gccStdenv = if (!stdenv.isDarwin) then stdenv else stdenv.override {
> +    allowedRequisites = null;
> +    cc = gcc;
> +    # Include unwrapped binaries like AS, etc. and remove libcxx/libcxxabi

@copumpkin Any idea why this happens when clang isn't available?

```
/nix/store/k3wk9jrs5jxzd0al882034qnd7hgl61m-gcc-wrapper-6.4.0/bin/as: assembler (clang) not installed
```
