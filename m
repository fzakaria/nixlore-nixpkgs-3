From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rustc: build with system llvm and jemalloc
Date: Wed, 07 Nov 2018 15:17:03 +0000
Message-ID: <49557.c436657909@nixpkgs.nixlore.dev>
In-Reply-To: <49557@nixpkgs.nixlore.dev>
References: <49557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49557#issuecomment-436657909
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does the removed comment about jemalloc prefixes from postPatch still apply?

~~~
$ nm /nix/store/42lsjkifndxxzn4i8c3iyl0rijrsan0v-jemalloc-5.1.0/lib/libjemalloc.dylib  | grep calloc
00000000000045a0 T _calloc
00000000000023b0 T _je_bootstrap_calloc
000000000004a4b0 t _zone_calloc
~~~
