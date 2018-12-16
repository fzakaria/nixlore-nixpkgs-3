From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] ghc: Add `enableDwarf` flag, off by default.
Date: Sun, 16 Dec 2018 14:09:25 +0000
Message-ID: <52255.c447646279@nixpkgs.nixlore.dev>
In-Reply-To: <52255@nixpkgs.nixlore.dev>
References: <52255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52255#issuecomment-447646279
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

More statistics on a larger package with many dependencies:

On this PR, `stack` via `NIX_PATH=nixpkgs=. nix-build -E 'with (import <nixpkgs> {}); haskell.packages.dwarf.ghc863.stack'`:
```
stack                139M
stack-stripped-S      40M
stack-stripped        24M

stack.gz              22M
stack-stripped-S.gz  9.0M
stack-stripped.gz    5.9M

stack.xz              14M
stack-stripped.xz    3.6M
stack-stripped-S.xz  5.5M
```
So here, the DWARF overhead is **3.5x** over nixpkgs' normal builds (and 3x when xz-compressed).
