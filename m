From: "wvhulle" <wvhulle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Compiling elm with GHC fails on NixOS 15.09.706.45128de (Dingo)
Date: Sun, 29 Nov 2015 13:33:09 +0000
Message-ID: <11346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11346
X-GitHub-Login: wvhulle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried to install elm-compiler 0.14.1 with `sudo nix-env -iA nixos.haskellPackages.elm-compiler_0_14_1` the following is output:
```
[31 of 62] Compiling Parse.Helpers    ( src/Parse/Helpers.hs, dist/build/Parse/Helpers.o )

src/Parse/Helpers.hs:208:1:
    Non type-variable argument in the constraint: Stream s m Char
    (Use FlexibleContexts to permit this)
    When checking that ‘betwixt’ has the inferred type
      betwixt :: forall b s u (m :: * -> *).
                 Stream s m Char =>
                 Char -> Char -> ParsecT s u m b -> ParsecT s u m b

µsrc/Parse/Helpers.hs:436:5:
    Non type-variable argument in the constraint: Stream s m Char
    (Use FlexibleContexts to permit this)
    When checking that ‘closeShader’ has the inferred type
      closeShader :: forall s u (m :: * -> *) a.
                     Stream s m Char =>
                     ([Char] -> a) -> ParsecT s u m a
    In an equation for ‘shader’:
        shader
          = do { try (string "[glsl|");
                 rawSrc <- closeShader id;
                 case glSource rawSrc of {
                   Left err -> parserFail . show $ err
                   Right tipe -> return ... } }
          where
              closeShader builder = choice [do { ... }, ....]
builder for ‘/nix/store/33lb429gjshnlfryc5jcdfrg5f7vn7ly-elm-compiler-0.14.1.drv’ failed with exit code 1
error: build of ‘/nix/store/33lb429gjshnlfryc5jcdfrg5f7vn7ly-elm-compiler-0.14.1.drv’ failed
```
I saw however that there is a newer version available on hackage versioned 0.15 with other dependencies.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/11346
