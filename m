From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libcxxabi: also install libc++abi.a
Date: Thu, 13 Dec 2018 21:19:03 +0000
Message-ID: <51960.rc241564842@nixpkgs.nixlore.dev>
In-Reply-To: <51960.patch.d8699a9a5b8f@nixpkgs.nixlore.dev>
References: <51960@nixpkgs.nixlore.dev> <51960.patch.d8699a9a5b8f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51960#discussion_r241564842
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/5/libc++abi.nix b/pkgs/development/compilers/llvm/5/libc++abi.nix
> @@ -33,6 +33,7 @@ stdenv.mkDerivation {
>      ''
>      else ''
>        install -d -m 755 $out/include $out/lib
> +      install -m 644 lib/libc++abi.a $out/lib

In glibc we have a static output. How about this one?
