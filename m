From: "jraygauthier" <jraygauthier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `hoogle data` attempt to create its database in the nix store
Date: Fri, 16 Oct 2015 02:07:08 +0000
Message-ID: <10411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10411
X-GitHub-Login: jraygauthier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
ghci>:hoogle map
Could not find some databases: default
Searching in:
  .
  /nix/store/rk4d6qaq2xiprifrskwhfnyl6c24p0rg-haskell-hoogle-4.2.41/share/i386-linux-ghc-7.10.1/hoogle-4.2.41/databases

There are no available databases, generate them with: hoogle data
```

```
$ hoogle data
hoogle: /nix/store/rk4d6qaq2xiprifrskwhfnyl6c24p0rg-haskell-hoogle-4.2.41/share/i386-linux-ghc-7.10.1/hoogle-4.2.41/databases: createDirectory: permission denied (Read-only file system)
```

I would have expected the database to be created in a dot file under `$HOME`.

Should I expect instead a immutable hoogle database in the nix store? I would be surprised.

Maybe of use: when installing the `hoogle` package, had the following warning:

```
Warning: haddock-interfaces: /nix/store/0h09r04ir4py88l61pa6jpikmg1i2v9n-haskell-bytestring-builder-0.10.6.0.0/share/doc/i386-linux-ghc-7.10.1/bytestring-builder-0.10.6.0.0/html/bytestring-builder.haddock doesn't exist or isn't a file
Warning: haddock-html: /nix/store/0h09r04ir4py88l61pa6jpikmg1i2v9n-haskell-bytestring-builder-0.10.6.0.0/share/doc/i386-linux-ghc-7.10.1/bytestring-builder-0.10.6.0.0/html doesn't exist or isn't a directory
Warning: haddock-interfaces: /nix/store/5yf53rhc56cvv1w8k8lmrx7bpb2qjcpm-haskell-nats-1/share/doc/i386-linux-ghc-7.10.1/nats-1/html/nats.haddock doesn't exist or isn't a file
Warning: haddock-html: /nix/store/5yf53rhc56cvv1w8k8lmrx7bpb2qjcpm-haskell-nats-1/share/doc/i386-linux-ghc-7.10.1/nats-1/html doesn't exist or isn't a directory
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/10411
