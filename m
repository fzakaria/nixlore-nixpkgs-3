From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Please backport ghc-8.8.3 into release-19.03
Date: Mon, 13 Apr 2020 11:54:11 +0000
Message-ID: <85100.c612868816@nixpkgs.nixlore.dev>
In-Reply-To: <85100@nixpkgs.nixlore.dev>
References: <85100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/85100#issuecomment-612868816
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem here is that the derivation for GHC-8.8.3 just hasn't been backported to 19.09.

GHC-8.8.3 is available on both 20.03 and unstable:

```console
$ nix repl channel:nixos-20.03
nix-repl> haskell.compiler.ghc883
«derivation /nix/store/2x4c3qxlc722yhjihw6jgdwl3nsn4q6z-ghc-8.8.3.drv»
$ nix repl channel:nixos-unstable
nix-repl> haskell.compiler.ghc883
«derivation /nix/store/00zjmk3xxv4a8gi3s4y2g74s9r1xy823-ghc-8.8.3.drv»
```

Please feel free to open up a PR backporting ghc883 to the 19.09 release.

Your other option is to use an older stackage resolver that uses ghc882 or ghc865.  I think LTS-15.1 or so uses ghc882 instead of ghc883.  Also, LTS-14 uses ghc865.
