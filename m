From: "PierreR" <PierreR@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Package IDs on http://hydra.cryp.to don't seem to match those from nixos.org
Date: Sun, 03 May 2015 17:32:08 +0000
Message-ID: <7679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7679
X-GitHub-Login: PierreR
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can't get a working `stylish-haskell` when using haskellngPackages.

First try:

```
> nix-env -f ~/nixpkgs -iA haskellngPackages.stylish-haskell
installing ‘haskell-stylish-haskell-0.5.13.0’
building path(s) ‘/nix/store/17w3idl7858lly2a8dlprahx6jkbg7jm-user-environment’
created 695 symlinks in user environment

```

But then:

```
stylish-haskell progs/PuppetResources.hs 
stylish-haskell: symbol lookup error: /nix/store/msf95ix0kkqhxg4bhv3j475j0jlay759-haskell-stylish-haskell-0.5.13.0/lib/ghc-7.10.1/stylish-haskell-0.5.13.0/libHSstylish-haskell-0.5.13.0-7eZIqieHNWQCliIYWOFPyr-ghc7.10.1.so: undefined symbol: haskezu0N1iENSCVOPFwLqkTeJh2r_LanguageziHaskellziExtsziAnnotatedziSyntax_zdtr3zzS_closure
```

Second try (after erasing haskellngPackages.stylish-haskell), I will add stylish-haskell to ~/.nixpgks/config.nix:

```
{
  provideOldHaskellAttributeNames = true;

  packageOverrides = super: let self = super.pkgs; in
  {
    hsDevEnv = self.haskellngPackages.ghcWithPackages (p: with p; [
      async attoparsec base16-bytestring bytestring case-insensitive containers
      cryptohash Diff directory either exceptions filecache Glob
      hashable hslogger hspec hlint HUnit lens lens-aeson pcre-utils
      mtl operational optparse-applicative parallel-io regex-pcre-builtin
      scientific servant servant-client strict-base-types stylish-haskell vector yaml
    ]);

  };
}

```

```
>  nix-env -f ~/nixpkgs -iA hsDevEnv                         
replacing old ‘ghc-7.10.1’
installing ‘ghc-7.10.1’
these derivations will be built:
  /nix/store/2hh4d5dnqjfq4wg90v5ai3mfqkai0qcw-ghc-7.10.1.drv
building path(s) ‘/nix/store/i00wl58v70bnag2aj5j508i0lf6zfvgh-ghc-7.10.1’
created 466 symlinks in user environment
Warning: haddock-interfaces: /nix/store/kqa9j6bvhal97vfw53sjj5dvy2vrsf37-haskell-nats-1/share/doc/x86_64-linux-ghc-7.10.1/nats-1/html/nats.haddock doesn't exist or isn't a file
Warning: haddock-html: /nix/store/kqa9j6bvhal97vfw53sjj5dvy2vrsf37-haskell-nats-1/share/doc/x86_64-linux-ghc-7.10.1/nats-1/html doesn't exist or isn't a directory
Warning: haddock-interfaces: /nix/store/vwr4g64m1nh1mqnm4wb9s5zcm0qi8865-haskell-either-4.3.3.2/share/doc/x86_64-linux-ghc-7.10.1/either-4.3.3.2/html/either.haddock doesn't exist or isn't a file
Warning: haddock-html: /nix/store/vwr4g64m1nh1mqnm4wb9s5zcm0qi8865-haskell-either-4.3.3.2/share/doc/x86_64-linux-ghc-7.10.1/either-4.3.3.2/html doesn't exist or isn't a directory
There are problems in package stylish-haskell-0.5.13.0:
  dependency "haskell-src-exts-1.16.0.1-ee302f10d377a662c6e5b92a4e19fb0a" doesn't exist
Warning: haddock-interfaces: /nix/store/7w1cfhcvxk1xs8zngvq7cjlsid6apc28-haskell-hspec-discover-2.1.7/share/doc/x86_64-linux-ghc-7.10.1/hspec-discover-2.1.7/html/hspec-discover.haddock doesn't exist or isn't a file
Warning: haddock-html: /nix/store/7w1cfhcvxk1xs8zngvq7cjlsid6apc28-haskell-hspec-discover-2.1.7/share/doc/x86_64-linux-ghc-7.10.1/hspec-discover-2.1.7/html doesn't exist or isn't a directory

The following packages are broken, either because they have a problem
listed above, or because they depend on a broken package.
stylish-haskell-0.5.13.0
builder for ‘/nix/store/2hh4d5dnqjfq4wg90v5ai3mfqkai0qcw-ghc-7.10.1.drv’ failed with exit code 1
error: build of ‘/nix/store/2hh4d5dnqjfq4wg90v5ai3mfqkai0qcw-ghc-7.10.1.drv’ failed

```

Note that I have set up the binary caches in /etc/nix/nix.conf:

```
binary-caches = https://cache.nixos.org/  http://hydra.cryp.to/ http://hydra.nixos.org/
trusted-binary-caches = http://hydra.nixos.org http://hydra.cryp.to
```

I am using the latest master from `nixpkgs` and `stylish-haskell` job is green on `hydra.cryp.to`.

The only rational explanation I can come up with is that there is another haskell-src-exts-1.16.0.1 that is used in my profile but with a different hash:

```
> ls /nix/store/ | grep haskell-src-exts  
6bh0njhvzwbgfcfw03li83hc9gcg8z30-haskell-haskell-src-exts-1.16.0.1.drv
ka31lq64qnl5f035izigkr6cw4qv4f8g-haskell-haskell-src-exts-1.16.0.1.drv
n5l1zbz4hamqmfvrx81xh1fsqywy5hnv-haskell-src-exts-1.16.0.1.tar.gz.drv
pwjd8bx4k1nph5zzk781dlq1fy3vd964-haskell-haskell-src-exts-1.16.0.1
q8h8hlbs7d052kba9f182k5nxbxf3sh9-haskell-src-exts-1.16.0.1.tar.gz.drv
qffn9li6g0chg908q5662z01scllmhjy-haskell-haskell-src-exts-ghc7.8.3-1.16.0.1-shared
s80k1864v642b4n219zbdyc6a5aqcm2h-haskell-src-exts-1.16.0.1.tar.gz.drv
vpdij5rlmkf69g76pq7z69c24cjlij0l-haskell-haskell-src-exts-1.16.0.1.drv

```

How can I fix this ?
Thanks for your help.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/7679
