From: "MithicSpirit" <MithicSpirit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] raddebugger: init at v0.9.30-alpha
Date: Sat, 03 Oct 2026 18:17:08 +0000
Message-ID: <555219.c5972082831@nixpkgs.nixlore.dev>
In-Reply-To: <555219@nixpkgs.nixlore.dev>
References: <555219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555219#issuecomment-5972082831
X-GitHub-Login: MithicSpirit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261003181708.Ggx9LSyM1CtGQiuIih4zfmm1LrxW-rwcdwRfjBK-zV8@z>

> > Being generic on compiler (build.sh needs to know whether to use clang or gcc).
> 
> Not quite sure what you mean by this, as it clearly uses "clang" in the invocation of build.sh, I haven't been able to get this compiled with gcc at all so far, hence the hard requirement on clang ( which is also the default compiler: https://github.com/EpicGames/raddebugger/blob/master/build.sh#L48 )
> 
> If we get gcc to build we can add this then ig

My PR compiles with gcc just fine. See `passthru.tests.raddebugger-gcc`. Switching `clangStdenv` to `stdenv` and the `clang` argument to `gcc` in this PR works for me as well. I do get some crashes on `gcc` though.

> I've also added you as a maintainer

Thank you
