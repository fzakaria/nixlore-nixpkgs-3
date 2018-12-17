From: "Twey" <Twey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libcxxabi: also install libc++abi.a
Date: Mon, 17 Dec 2018 12:24:49 +0000
Message-ID: <51960.rc242127171@nixpkgs.nixlore.dev>
In-Reply-To: <51960.rc241564842@nixpkgs.nixlore.dev>
References: <51960@nixpkgs.nixlore.dev> <51960.rc241564842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51960#discussion_r242127171
X-GitHub-Login: Twey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/5/libc++abi.nix b/pkgs/development/compilers/llvm/5/libc++abi.nix
> @@ -33,6 +33,7 @@ stdenv.mkDerivation {
>      ''
>      else ''
>        install -d -m 755 $out/include $out/lib
> +      install -m 644 lib/libc++abi.a $out/lib

I feel like it would be weird to have an `enableStatic` flag just for `libc++abi`.  If anything it should go in `libc++` — since static `libc++` is useless without static `libc++abi`.

Are we okay to merge this?
