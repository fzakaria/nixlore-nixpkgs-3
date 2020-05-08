From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add libgccjit
Date: Fri, 08 May 2020 22:03:10 +0000
Message-ID: <87157.c626040281@nixpkgs.nixlore.dev>
In-Reply-To: <87157@nixpkgs.nixlore.dev>
References: <87157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87157#issuecomment-626040281
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Why do we need this line, though? It'd be nice if we could remove that bit, but doing so results in a broken jitter, similar to what I was seeing in my earlier efforts.
> 
> ```nix
> LIBRARY_PATH = "${lib.getLib stdenv.cc.libc}/lib";
> ```

libgccjit needs to know where libc & other runtime libs are. Normally we do this by inserting the flags through cc-wrapper's gcc. But libgccjit doesn't invoke gcc at all, so we need another way to do this. We could get rid of it if we could somehow wrap the library and setting that environment variable, but that's not quite possible in the same way we can do in a binary. This is basically the same situation as libclang is in: see https://github.com/NixOS/nixpkgs/issues/43366.
