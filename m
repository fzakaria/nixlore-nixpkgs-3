From: "angerman" <angerman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] llvm for windows cross compiler
Date: Mon, 22 Apr 2019 02:24:24 +0000
Message-ID: <59865.r228940757@nixpkgs.nixlore.dev>
In-Reply-To: <59865@nixpkgs.nixlore.dev>
References: <59865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59865#pullrequestreview-228940757
X-GitHub-Login: angerman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Please don't use LLVM for windows. Use the NCG. The GHC LLVM backend has serious flaws on x86_64. See https://downloads.haskell.org/~ghc/8.6.4/docs/html/users_guide/8.6.4-notes.html#known-issues

Use the `cross-ncg` flavour, see: https://github.com/ghc/ghc/blob/36e51406eb5c551f6fdc5b2f9e087c1d3a809141/mk/build.mk.sample#L31-L32
