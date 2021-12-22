From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unwrapped GCC is propagated to user environments
Date: Wed, 22 Dec 2021 20:01:32 +0000
Message-ID: <21751.c999830217@nixpkgs.nixlore.dev>
In-Reply-To: <21751@nixpkgs.nixlore.dev>
References: <21751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21751#issuecomment-999830217
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If it helps, I have confirmed that https://github.com/autoconf-archive/autoconf-archive/pull/207/commits/9c26407efb0322dda2c08fada6a67dde1c690e74 is the particular commit that causes the `AX_PROG_CC_FOR_BUILD` macro to guess the prefixed name for [this configure.ac](https://github.com/Singular/Singular/blob/0c26a150cc7724e89eac99e4b5d787d781c422f0/omalloc/configure.ac). `./configure` is called with the following flags: `--disable-option-checking --prefix=/home/collares/nixpkgs/outputs/out --disable-static --with-ntl=/nix/store/hrwzsb11xf9w7saygfjdczf2mqff62il-ntl-11.5.1 --disable-pyobject-module --enable-doc-build --enable-gfanlib CC=gcc CXX=g++ --enable-omalloc OMALLOC_LIBS=/home/collares/source/omalloc/libomalloc.la OMALLOC_INCLUDES=-I/home/collares/source --with-Singular RESOURCES_LIBS=/home/collares/source/resources/libsingular_resources.la 'RESOURCES_INCLUDES=-I/home/collares/source ' FACTORY_LIBS=/home/collares/source/factory/libfactory.la 'FACTORY_INCLUDES=-I/home/collares/source -I/home/collares/source/factory -I/home/collares/source/factory/include' --cache-file=/dev/null --srcdir=.`

By the way, is it possible for `$build` to be empty? I thought it always referred to the build arch (unless the arch is super bizarre and can't be detected), even if `--build` wasn't passed explicitly as a command line argument. If not, then it seems clear that this commit really tries the prefixed compiler, because it does `pushdef([CC], CC_FOR_BUILD)` (when `CC_FOR_BUILD` is empty), `pushdef([ac_tool_prefix], ac_build_tool_prefix)` and `ac_build_tool_prefix="$build-"`, so [this](https://git.savannah.gnu.org/gitweb/?p=autoconf.git;a=blob;f=lib/autoconf/c.m4;hb=HEAD#l468) is going to try the prefixed compiler.
