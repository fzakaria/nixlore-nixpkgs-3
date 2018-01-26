From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GHCJS: no Cabal in the global package database
Date: Fri, 26 Jan 2018 21:34:36 +0000
Message-ID: <32847.c360910441@nixpkgs.nixlore.dev>
In-Reply-To: <32847@nixpkgs.nixlore.dev>
References: <32847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32847#issuecomment-360910441
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
$ nix-shell -p "haskell.packages.ghcjsHEAD.ghcWithPackages (hp: [ hp.Cabal ])"
nix-shell> ghcjs-pkg list
/nix/store/4ijhgv9zdc7m7iwijj8s8hd2iczmqmba-ghcjs-0.2.020170323-with-packages/lib/ghcjs-0.2.020170323/package.conf.d
    Cabal-1.24.0.0
    array-0.5.1.1
    base-4.9.0.0
    binary-0.8.3.0
    bytestring-0.10.8.1
    containers-0.5.7.1
    deepseq-1.4.2.0
    directory-1.2.6.2
    filepath-1.4.1.1
    ghc-8.0.1
    ghc-boot-8.0.1
    ghc-boot-th-8.0.1
    ghc-prim-0.5.0.0
    ghci-8.0.1
    ghcjs-prim-0.1.0.0
    ghcjs-th-0.1.0.0
    integer-gmp-1.0.0.1
    pretty-1.1.3.3
    primitive-0.6.1.0
    process-1.4.2.0
    rts-1.0
    template-haskell-2.11.0.0
    time-1.6.0.1
    transformers-0.5.2.0
    unix-2.7.2.0
```

Does that help?
