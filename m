From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rustc: build with system llvm and jemalloc
Date: Wed, 07 Nov 2018 15:07:38 +0000
Message-ID: <49557.c436654492@nixpkgs.nixlore.dev>
In-Reply-To: <49557@nixpkgs.nixlore.dev>
References: <49557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49557#issuecomment-436654492
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have added

~~~
++ optional (stdenv.isDarwin && !withBundledLLVM) "-lc++"
~~~

Since the C++ standard library is libc++ on Darwin and the `--push-state` and `--as-needed` options are not known by LLVM ld (?). Now linking fails on missing jemalloc symbols, which is interesting, since configure reports that it finds jemalloc.
