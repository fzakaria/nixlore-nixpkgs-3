From: "DavidEGrayson" <DavidEGrayson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/cc-wrapper: Fix bug if dynamicLinker not found
Date: Mon, 06 Nov 2017 21:42:18 +0000
Message-ID: <31209.c342296986@nixpkgs.nixlore.dev>
In-Reply-To: <31209@nixpkgs.nixlore.dev>
References: <31209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31209#issuecomment-342296986
X-GitHub-Login: DavidEGrayson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bnikolic  I'm not sure if this is helpful for your sys-includes problem, but I use two patches for mingw-w64 GCC to make the search paths correct:

https://github.com/DavidEGrayson/nixcrpkgs/blob/6501664/mingw-w64/gcc/cppdefault.patch
https://github.com/DavidEGrayson/nixcrpkgs/blob/6501664/mingw-w64/gcc/mingw-search-paths.patch

The default search path for my toolchain is:

```text
 /nix/store/hvi2parp3nrcvic4ls6yppdq43nbjpgz-gcc-6.3.0-i686-w64-mingw32/lib/gcc/i686-w64-mingw32/6.3.0/include
 /nix/store/hvi2parp3nrcvic4ls6yppdq43nbjpgz-gcc-6.3.0-i686-w64-mingw32/lib/gcc/i686-w64-mingw32/6.3.0/include-fixed
 /nix/store/7n257w326q1i0xdshgm2l35ywmik50y9-mingw-w64-2017-08-03-i686-w64-mingw32/include
 /nix/store/hvi2parp3nrcvic4ls6yppdq43nbjpgz-gcc-6.3.0-i686-w64-mingw32/lib/gcc/i686-w64-mingw32/6.3.0/../../../../i686-w64-mingw32/include
```

You might also want to look at the Arch Linux recipe for mingw-w64-gcc:

https://www.archlinux.org/packages/community/x86_64/mingw-w64-gcc/

The default header search path is defined in `gcc/cppdefault.c` and is controlled by several variables from target-specific headers.  (Sometimes the target-specific headers tell cppdefault.c exactly what to do, bypassing all the logic in it.  But I think that's not the case for MinGW.)
