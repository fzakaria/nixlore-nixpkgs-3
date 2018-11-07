From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rustc: build with system llvm and jemalloc
Date: Wed, 07 Nov 2018 19:39:19 +0000
Message-ID: <49557.c436751308@nixpkgs.nixlore.dev>
In-Reply-To: <49557@nixpkgs.nixlore.dev>
References: <49557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49557#issuecomment-436751308
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Mic92 I think Rust imports jemalloc itself through jemalloc_sys.

I am now rebuilding jemalloc and rustc with the `je_` prefixes to see if that helps (I guess there are symbol clashes between C [mc]alloc/free and jemalloc's equivalents without the prefix).
