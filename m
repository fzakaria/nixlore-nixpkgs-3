From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libcxxabi: also install libc++abi.a
Date: Sat, 15 Dec 2018 01:20:33 +0000
Message-ID: <51960.rc241931368@nixpkgs.nixlore.dev>
In-Reply-To: <51960.rc241564842@nixpkgs.nixlore.dev>
References: <51960@nixpkgs.nixlore.dev> <51960.rc241564842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51960#discussion_r241931368
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/5/libc++abi.nix b/pkgs/development/compilers/llvm/5/libc++abi.nix
> @@ -33,6 +33,7 @@ stdenv.mkDerivation {
>      ''
>      else ''
>        install -d -m 755 $out/include $out/lib
> +      install -m 644 lib/libc++abi.a $out/lib

Yeah dontDisableStatic would be fine as well. The double negative is kind of awkward in my opinion though.

But yeah, this sounds okay if it's consistent with how we handle gcc.
