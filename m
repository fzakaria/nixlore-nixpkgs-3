From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskellPackages: remove dependency of $out on $doc
Date: Wed, 06 Apr 2022 16:04:16 +0000
Message-ID: <87267.c1090442763@nixpkgs.nixlore.dev>
In-Reply-To: <87267@nixpkgs.nixlore.dev>
References: <87267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/87267#issuecomment-1090442763
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Would it be feasible to move just the conf file into a separate output as is, for now? It would still pull `doc` outputs when doing any compilation but at least it would not pull them for not-statically-built programs substituted from binary cache.

Not sure how common the use case is but for me, the majority of CI runs consist of executing a program that changes and needs to be rebuilt rarely. And compiling it statically just to avoid pulling in docs is annoying.

**Edit:** Looks like `enableSharedExecutables` defaults to `false` but the package still pulls in Haskell dependencies, so that should probably be tackled separately:

```python
/nix/store/rp5jm8vj61l2cbji5vsy2mcjl3kzn5xp-nix-shell
└───/: …eclare -x HOST_PATH="/nix/store/72cbjdw9qs0rx8c6g9203jhb0g6vvcsb-my-hakyll-site-0.0.1/bin:…
    → /nix/store/72cbjdw9qs0rx8c6g9203jhb0g6vvcsb-my-hakyll-site-0.0.1
    ├───bin/site: …pandoc.pandoc_bindir./nix/store/23c746nqaivrb8f8jxdyj5p9czwc99z4-pandoc-2.14.0.3/bin.pandoc_libd…
    │   → /nix/store/23c746nqaivrb8f8jxdyj5p9czwc99z4-pandoc-2.14.0.3
    │   └───lib/ghc-8.10.7/package.conf.d/pandoc-2.14.0.3-1FkneAYH54w6jMExsM7ypC.conf: …dock-interfaces:.    /nix/store/5d0rkmlxyx4dvjx4lvxnvv0xja8p4>
    │       → /nix/store/5d0rkmlxyx4dvjx4lvxnvv0xja8p4482-pandoc-2.14.0.3-doc
```

**Edit 2:** Turns out the respective dependencies’ `Paths` modules are responsible so we need to resolve this by nuking the references like `pkgs.pandoc` does.
