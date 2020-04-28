From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libbfd: fix build
Date: Tue, 28 Apr 2020 22:14:19 +0000
Message-ID: <86260.rc416956271@nixpkgs.nixlore.dev>
In-Reply-To: <86260.patch.7550ab98b0a3@nixpkgs.nixlore.dev>
References: <86260@nixpkgs.nixlore.dev> <86260.patch.7550ab98b0a3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86260#discussion_r416956271
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/binutils/build-components-separately.patch b/pkgs/development/tools/misc/binutils/build-components-separately.patch
> @@ -33,26 +22,27 @@ index 9a183c1628..8728837384 100644
> [...]
>  -    SHARED_LIBADD="-L`pwd`/../libiberty -liberty -L`pwd`/../intl -lintl -lcygwin -lkernel32"
>  +    SHARED_LIBADD="-liberty -lintl -lcygwin -lkernel32"
>     ;;
>   
> -   # Hack to build or1k-src on OSX
> -   or1k*-*-darwin*)
> +-  # Use built-in libintl on macOS, since it is not provided by libc.
> ++  # Hack to build or1k-src on OSX

```suggestion
   # Use built-in libintl on macOS, since it is not provided by libc.
```
I don't think it is worth changing the comment
