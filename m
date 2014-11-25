From: "wcbeard" <wcbeard@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ghc-7.8.3 fails to build on OSX Yosemite
Date: Tue, 25 Nov 2014 05:28:52 +0000
Message-ID: <5122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5122
X-GitHub-Login: wcbeard
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The full gist is [here](https://gist.github.com/d10genes/01043723aed47313e4d0). The error from trying `nix-env -i ghc-7.8.3-wrapper` is

```
utils/genprimopcode/Lexer.hs:317:41:
    Couldn't match expected type ‘[Char]’ with actual type ‘Int#’
    In the first argument of ‘(>=)’, namely ‘offset’
    In the expression: (offset >= "0#")

utils/genprimopcode/Lexer.hs:317:41:
    Couldn't match expected type ‘Int#’ with actual type ‘Bool’
    In the expression: (offset >= "0#")
    In the first argument of ‘(&&)’, namely
      ‘(tagToEnum# (offset >= "0#"))’
    In the expression:
      (tagToEnum# (offset >= "0#")) && (tagToEnum# (check == "ord_c"))

utils/genprimopcode/Lexer.hs:317:73:
    Couldn't match expected type ‘[Char]’ with actual type ‘Int#’
    In the first argument of ‘(==)’, namely ‘check’
    In the expression: (check == "ord_c")

utils/genprimopcode/Lexer.hs:317:73:
    Couldn't match expected type ‘Int#’ with actual type ‘Bool’
    In the expression: (check == "ord_c")
    In the second argument of ‘(&&)’, namely
      ‘(tagToEnum# (check == "ord_c"))’
    In the expression:
      (tagToEnum# (offset >= "0#")) && (tagToEnum# (check == "ord_c"))
make[1]: *** [utils/genprimopcode/dist/build/Lexer.o] Error 1
make: *** [all] Error 2
builder for `/nix/store/fpp750iz53lq9mn2c00cshj2cixwla8s-ghc-7.8.3.drv' failed with exit code 2
cannot build derivation `/nix/store/jnbmxgbzxdk5sslq1584dbxcxd7x618h-ghc-7.8.3-wrapper.drv': 1 dependencies couldn't be built
error: build of `/nix/store/jnbmxgbzxdk5sslq1584dbxcxd7x618h-ghc-7.8.3-wrapper.drv' failed
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/5122
