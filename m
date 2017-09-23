From: "vaibhavsagar" <vaibhavsagar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't load compiled code with GHC API using ghcWithPackages
Date: Sat, 23 Sep 2017 08:41:36 +0000
Message-ID: <29656.c331620406@nixpkgs.nixlore.dev>
In-Reply-To: <29656@nixpkgs.nixlore.dev>
References: <29656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29656#issuecomment-331620406
X-GitHub-Login: vaibhavsagar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The plot thickens...

```bash
$ nix-shell
(...)

[nix-shell]$ cabal configure
Warning: The package list for 'hackage.haskell.org' does not exist. Run 'cabal
update' to download it.
Resolving dependencies...
Configuring babys-first-ghc-api-call-0.1.0.0...

[nix-shell]$ cabal build
Building babys-first-ghc-api-call-0.1.0.0...
Preprocessing executable 'babys-first-ghc-api-call' for
babys-first-ghc-api-call-0.1.0.0...
[1 of 1] Compiling Main             ( Main.hs, dist/build/babys-first-ghc-api-call/babys-first-ghc-api-call-tmp/Main.o )
Linking dist/build/babys-first-ghc-api-call/babys-first-ghc-api-call ...

[nix-shell]$ cabal run
Preprocessing executable 'babys-first-ghc-api-call' for
babys-first-ghc-api-call-0.1.0.0...
Running babys-first-ghc-api-call...
"Hello world!"
```

Does this mean I need to override the Haskell builder?
