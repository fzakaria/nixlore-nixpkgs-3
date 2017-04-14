From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Link to libraries through absolute paths?
Date: Fri, 14 Apr 2017 01:49:29 +0000
Message-ID: <24844.c294065480@nixpkgs.nixlore.dev>
In-Reply-To: <24844@nixpkgs.nixlore.dev>
References: <24844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24844#issuecomment-294065480
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
philip@katara ~/c/n/cabal2nix (master)> strace -e trace=file result/bin/hoogle 2>&1 | grep "open.*so.*= 3.*" | wc -l
128
philip@katara ~/c/n/cabal2nix (master)> strace -e trace=file result/bin/hoogle 2>&1 | grep "open.*so.*= -1.*" | wc -l
8829
philip@katara ~/c/n/cabal2nix (master)> strace -e trace=file result/bin/purs  2>&1 | grep "open.*so.*= 3.*" | wc -l
166
philip@katara ~/c/n/cabal2nix (master)> strace -e trace=file result/bin/purs 2>&1 | grep "open.*so.*= -1.*" | wc -l
14615
```

That’s the current ratio of `.so` stat hits to misses for `hoogle` and the purescript compiler. `hoogle` has a startup time delay of 2s and `purs` of >4s on my SSD-based system. When compiled statically, the startup of both programs is instantaneous. cc @peti
