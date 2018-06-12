From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Building nixpkgs.haskell.packages.ghcjs.distributive fails
Date: Tue, 12 Jun 2018 15:20:29 +0000
Message-ID: <41806.c396628796@nixpkgs.nixlore.dev>
In-Reply-To: <41806@nixpkgs.nixlore.dev>
References: <41806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41806#issuecomment-396628796
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So we don't think transformers-compat is really the issue here. It shouldn't even be needed for ghcjs. The root cause appears to be that transfomers is builtin to GHCJS but Nixpkgs is not aware of it correctly:

```
$ ghcjs-pkg list -v
GHCJS package manager version 8.2.2
Timestamp 1970-01-01 00:00:01 UTC for /nix/store/xxfi11182zb2wqnmr0rkf0fdvhvqnlf2-ghcjs-8.2.0.1/libexec/package.conf.d/package.cache
using cache: /nix/store/xxfi11182zb2wqnmr0rkf0fdvhvqnlf2-ghcjs-8.2.0.1/libexec/package.conf.d/package.cache
db stack: ["/nix/store/xxfi11182zb2wqnmr0rkf0fdvhvqnlf2-ghcjs-8.2.0.1/libexec/package.conf.d"]
flag db stack: ["/nix/store/xxfi11182zb2wqnmr0rkf0fdvhvqnlf2-ghcjs-8.2.0.1/libexec/package.conf.d"]
/nix/store/xxfi11182zb2wqnmr0rkf0fdvhvqnlf2-ghcjs-8.2.0.1/libexec/package.conf.d
    Cabal-2.0.1.0 (Cabal-2.0.1.0-4SF5bTgf8uRFHilm8JbW3B)
    array-0.5.2.0 (array-0.5.2.0-IVj6PzCng6rEeSmnkJVc4c)
    base-4.10.1.0 (base-4.10.1.0-DuxFDcnl7HKKK3wxhYafB1)
    binary-0.8.5.1 (binary-0.8.5.1-ALzO2BWjAPP5HK6rDyM5Ez)
    bytestring-0.10.8.2 (bytestring-0.10.8.2-JNdgga9938ECdWPoxsaK2A)
    containers-0.5.10.2 (containers-0.5.10.2-9DI272UIy6s2SQuD3F70c5)
    deepseq-1.4.3.0 (deepseq-1.4.3.0-CGHPJ73R5W952UnsBn6B8R)
    directory-1.3.0.2 (directory-1.3.0.2-hV0ypLow2l68gdR8WWeqR)
    filepath-1.4.1.2 (filepath-1.4.1.2-HsluXyJdhkbFZY1WYwc5oL)
    (ghc-8.2.2 (ghc-8.2.2-3G5Ru8gmcJL8uBQ372eqHJ))
    ghc-boot-8.2.2 (ghc-boot-8.2.2-KIpvuZd1YAm38y7bF3fZcb)
    ghc-boot-th-8.2.2 (ghc-boot-th-8.2.2-DTRLqtrKgRNDP2PY9r0n5)
    ghc-prim-0.5.1.1 (ghc-prim-0.5.1.1-7UiAmegvHVuFzwVDFOv8fE)
    ghci-8.2.2 (ghci-8.2.2-A4kaaqQ4Vmy6n31DCUDFBX)
    ghcjs-prim-0.1.1.0 (ghcjs-prim-0.1.1.0-Lw1qzAJ9IR31NFzWC6t27Z)
    ghcjs-th-0.1.0.0 (ghcjs-th-0.1.0.0-HwOCvEPUvIjEsjeMiB5qiq)
    integer-gmp-1.0.1.0 (integer-gmp-1.0.1.0-ESU36R2qYi71eTQfsks4mM)
    pretty-1.1.3.3 (pretty-1.1.3.3-C0ohXD3PAbYEH1bCEDflEy)
    process-1.6.1.0 (process-1.6.1.0-GJHo9OugDJRJXWIJ0OUVV9)
    rts-1.0 (rts)
    template-haskell-2.12.0.0 (template-haskell-2.12.0.0-Eyc5VNYLRr62krNFdMFA2P)
    time-1.8.0.2 (time-1.8.0.2-Lf3cI0N6xjD8pQyNwoRaJx)
    transformers-0.5.2.0 (transformers-0.5.2.0-HtEf5nV5vOXJgl7pipqNkj)
    unix-2.7.2.2 (unix-2.7.2.2-2FfmAzRrBeq1Lo2aZ6Hsjz)
```

So the failure comes from ```transformers-0.5.2.0-HtEf5nV5vOXJgl7pipqNkj``` vs ```transformers-0.5.2.0``` but we're not sure why Cabal is picking up the two different versions. A quick attempt at settings ```transformers = null;``` doesn't appear to fix it though.

/cc @ElvishJerricco
