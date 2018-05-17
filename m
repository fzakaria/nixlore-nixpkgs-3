From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fix ghc bootstrap on non-nixos nonstd-storepath
Date: Thu, 17 May 2018 17:57:47 +0000
Message-ID: <40691.c389954961@nixpkgs.nixlore.dev>
In-Reply-To: <40691@nixpkgs.nixlore.dev>
References: <40691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40691#issuecomment-389954961
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40691&attempt_id=71a5d67f-cf2e-4b03-8ebb-6188d716fb7e)

Attempted: haskell.compiler.ghc7103Binary, haskellPackages.ghc

Partial log (click to expand)
```
     warning: macro expansion producing 'defined' has undefined behavior [-Wexpansion-to-defined]

/nix/store/p5l238l1m6n55pwpsri66r67aj9yq4jm-ghc-7.10.3-binary/lib/ghc-7.10.3/include/rts/storage/ClosureMacros.h:503:56:
     note: expanded from macro 'ZERO_SLOP_FOR_SANITY_CHECK'
#define ZERO_SLOP_FOR_SANITY_CHECK (defined(DEBUG) && !defined(THREADED_RTS))
                                                       ^
9 warnings generated.
compilation ok
/nix/store/p5l238l1m6n55pwpsri66r67aj9yq4jm-ghc-7.10.3-binary
/nix/store/qfhwiq46wws3zlayz3smi422rz8lnwxc-ghc-8.2.2
```
