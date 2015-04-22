From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix haskellng packages using ghc 7.6.3.
Date: Wed, 22 Apr 2015 13:05:57 +0000
Message-ID: <7510.c95169255@nixpkgs.nixlore.dev>
In-Reply-To: <7510@nixpkgs.nixlore.dev>
References: <7510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7510#issuecomment-95169255
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`xhtml` is not a core package in GHC 7.6.3: 

```
$ /nix/store/5pb2702lscrjwgfcn8bnil7d3za397xd-ghc-7.6.3/bin/ghc-pkg list
/nix/store/5pb2702lscrjwgfcn8bnil7d3za397xd-ghc-7.6.3/lib/ghc-7.6.3/package.conf.d
   Cabal-1.16.0
   array-0.4.0.1
   base-4.6.0.1
   bin-package-db-0.0.0.0
   binary-0.5.1.1
   bytestring-0.10.0.2
   containers-0.5.0.0
   deepseq-1.3.0.1
   directory-1.2.0.1
   filepath-1.3.0.1
   ghc-7.6.3
   ghc-prim-0.3.0.0
   haskell2010-1.1.1.0
   haskell98-2.0.0.2
   hoopl-3.9.0.0
   hpc-0.6.0.0
   integer-gmp-0.5.0.0
   old-locale-1.0.0.5
   old-time-1.1.0.1
   pretty-1.1.1.0
   process-1.1.0.2
   rts-1.0
   template-haskell-2.8.0.0
   time-1.4.0.1
   unix-2.6.0.1
```

What exactly is the problem that this patch ought to fix?
