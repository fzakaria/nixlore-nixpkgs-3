From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Use mrustc to bootstrap Rust compiler
Date: Fri, 17 Jul 2026 19:11:14 +0000
Message-ID: <72606.c5006658830@nixpkgs.nixlore.dev>
In-Reply-To: <72606@nixpkgs.nixlore.dev>
References: <72606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/72606#issuecomment-5006658830
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> * five llvm versions (17..21), some of which had already been removed from nixpkgs.

A thought I had related to this is that this isn't necessarily a huge issue as these would exclusively be used for bootstrap and not otherwise exposed; just as we also use ancient gcc versions for our C compiler bootstrap. These would also only need to be able to compile rust and nothing else which I imagine allows for quite some trimming down.

> * currently rustc takes 40-60 minutes to build on my machine. this is something i do regularly for various purposes on `staging`. if we add ten rustc versions (close to where we are now!), that trivially becomes at least a five hour chain on our machine (we've tested this before)

May I ask which CPU this is? I'm asking because we need some baseline to compare when discussing perf.

I'd say a 6 y/o mid-range chip like the 5800X would be a decent baseline for the minimum that we can expect a contributor to use when regularly doing such builds.

Has this rustc chain been optimised for build time? Only the last stage would need to be tuned to generate fast binaries. The slop PR author claimed to have had 7min per intermediate rustc on a quite fast CPU. If it took twice that on a less performant CPU, that wouldn't be nearly as bad?
