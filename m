From: "DavidEGrayson" <DavidEGrayson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] Make cross-compiling with the crossSystem argument work
Date: Sat, 24 Sep 2016 21:08:42 +0000
Message-ID: <18386.c249387745@nixpkgs.nixlore.dev>
In-Reply-To: <18386@nixpkgs.nixlore.dev>
References: <18386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18386#issuecomment-249387745
X-GitHub-Login: DavidEGrayson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey, the `--with-headers` argument to GCC's configure script, which [we are using for cross-compilation](https://github.com/NixOS/nixpkgs/blob/d4eac0278ca188aa236b6a7f0fbb15f8ee4273d0/pkgs/development/compilers/gcc/5/default.nix#L170) is deprecated according to the in-tree documentation of GCC 5.4.0 and 6.2.0:

https://github.com/gcc-mirror/gcc/blob/gcc-5_4_0-release/gcc/doc/install.texi#L2020-L2022
https://github.com/gcc-mirror/gcc/blob/gcc-6_2_0-release/gcc/doc/install.texi#L2069-L2071

The documentation says you are supposed to use `--with-sysroot` instead.  Assuming that `--with-sysroot` works, are there any objections to changing the GCC recipe to use it in this pull request, even if it is not strictly necessary?  This would only affect cross-compilation.  Besides switching away from a deprecated option, one of the benefits is that the headers of the cross libc would not get copied into the GCC output, so we would save some space.
