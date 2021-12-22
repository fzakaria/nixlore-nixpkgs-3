From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unwrapped GCC is propagated to user environments
Date: Wed, 22 Dec 2021 20:41:16 +0000
Message-ID: <21751.c999868125@nixpkgs.nixlore.dev>
In-Reply-To: <21751@nixpkgs.nixlore.dev>
References: <21751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21751#issuecomment-999868125
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think we just need to prevent `gcc-unwrapped` from creating prefixed compilers if `--program-prefix=""`. `targetPrefix` should be accurate and the only way to find the compiler. It seems like as a quick fix we could delete all symlinks in gcc's `$out/bin`, although I'm a bit confused by `${stdenv.targetPlatform.config}-gcc-{ar, nm, ...}` which seem to be proper binaries?
