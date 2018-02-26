From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildPackages should not know about the top-level targetPlatform
Date: Mon, 26 Feb 2018 22:05:58 +0000
Message-ID: <35543.c368667676@nixpkgs.nixlore.dev>
In-Reply-To: <35543@nixpkgs.nixlore.dev>
References: <35543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/35543#issuecomment-368667676
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can you show real examples?

- `depsHostHost`: it's pathalogical on its own, haha. But it can be induced through the way propagated dependencies work. I could complicate that algorithm, but it is already pretty crazy already.

- `depsBuildTarget` `depsTargetTarget`: compilers with build systems we don't like :). `depsTargetTarget` is used by cc-wrapper and GHC propagated as `depsTargetTargetPropagated`. cc-wrapper uses it for libc, since libc is morally a `buildInput` downstream. GHC uses it for `gmp`; likewise, downstream->`base`->`integer-gmp`->`gmp` is morally a `buildInputs` chain.

Btw I used to `__` prefix these to scare people a way from them hehe, but then Eelco wanted to just use that for actual Nix builtins which makes sense.
