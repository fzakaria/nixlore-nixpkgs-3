From: "knedlsepp" <knedlsepp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Failing Darwin packages
Date: Sat, 17 Sep 2016 08:25:04 +0000
Message-ID: <18067.c247757156@nixpkgs.nixlore.dev>
In-Reply-To: <18067@nixpkgs.nixlore.dev>
References: <18067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18067#issuecomment-247757156
X-GitHub-Login: knedlsepp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just as a note: I think the problems of `python2.7-Cython` and `gdal`  #18194  are somehow related. Both fail on building python extensions by wrongly choosing `clang` instead of `clang++` as the CXX compiler and thus cannot find the C++ Standard Library headers.

It seems this is a distutils problem. I can't even get the [simplest c++ example](https://en.wikibooks.org/wiki/Python_Programming/Extending_with_C%2B%2B) to work:
