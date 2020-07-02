From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Fully static Haskell executables - overview issue
Date: Thu, 02 Jul 2020 12:46:14 +0000
Message-ID: <43795.c652984518@nixpkgs.nixlore.dev>
In-Reply-To: <43795@nixpkgs.nixlore.dev>
References: <43795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43795#issuecomment-652984518
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is it possible to build a statically linked ghc? I want to `runghc` in an environment with a different glibc (aws lambda). I can currently run haskell programs that I've statically compiled but now I want to go more meta and run the compiler itself statically.

@shmish111 This has not been explored properly yet. It might be possible to build a statically linked `ghc` executable (which would perhaps allow you to have a fully static interpreter for `ghci`/`runghc`/`runhaskell`) but it is not clear yet whether there are other things that wouldn't work then, e.g. ghci usually loads dynamic libraries during TemplateHaskell and so on, and I'm not sure if anybody has tried whether that would still work with static ghc.
