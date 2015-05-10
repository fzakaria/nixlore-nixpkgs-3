From: "vandenoever" <vandenoever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: elm is broken
Date: Sun, 10 May 2015 17:01:30 +0000
Message-ID: <7789.c100668559@nixpkgs.nixlore.dev>
In-Reply-To: <7789@nixpkgs.nixlore.dev>
References: <7789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7789#issuecomment-100668559
X-GitHub-Login: vandenoever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/pull/7791 fixes the compilation of language-glsl which removes one error on the way to being able to compile elm-compiler with GHC 7.10.

Two errors remain in elm-compiler itself:
```
src/Parse/Helpers.hs:210:1:
    Non type-variable argument in the constraint: Stream s m Char
    (Use FlexibleContexts to permit this)
    When checking that ‘betwixt’ has the inferred type
      betwixt :: forall b s u (m :: * -> *).
                 Stream s m Char =>
                 Char -> Char -> ParsecT s u m b -> ParsecT s u m b

src/Parse/Helpers.hs:448:5:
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
```
Which can be 'fixed' with:
```
diff --git a/pkgs/development/haskell-modules/configuration-ghc-7.10.x.nix b/pkgs/development/haskell-modules/configuration-ghc-7.10.x.nix
index a05f70e..cc074ee 100644
--- a/pkgs/development/haskell-modules/configuration-ghc-7.10.x.nix
+++ b/pkgs/development/haskell-modules/configuration-ghc-7.10.x.nix
@@ -304,6 +304,8 @@ self: super: {
   # https://github.com/bos/bloomfilter/issues/11
   bloomfilter = dontHaddock (appendConfigureFlag super.bloomfilter "--ghc-option=-XFlexibleContexts");

+  elm-compiler = appendConfigureFlag super.elm-compiler "--ghc-option=-XFlexibleContexts";
+
   # https://github.com/ocharles/tasty-rerun/issues/5
   tasty-rerun = dontHaddock (appendConfigureFlag super.tasty-rerun "--ghc-option=-XFlexibleContexts");
```
but then two new errors crop up:
```
src/Docs.hs:127:26:
    No instance for (Foldable t0) arising from a use of ‘elem’
    The type variable ‘t0’ is ambiguous
    Note: there are several potential instances:
      instance Foldable (Control.Applicative.Const m)
        -- Defined in ‘Control.Applicative’
      instance Foldable (Either a) -- Defined in ‘Data.Foldable’
      instance Foldable Data.Functor.Identity.Identity
        -- Defined in ‘Data.Functor.Identity’
      ...plus 27 others
    In the first argument of ‘dropWhile’, namely
      ‘(`elem`
        " \n\
        \\r")’
    In the first argument of ‘(.)’, namely
      ‘dropWhile
         (`elem`
          " \n\
          \\r")’
    In the expression:
      dropWhile
        (`elem`
         " \n\
         \\r")
      . drop 2

src/Docs.hs:127:33:
    No instance for (Data.String.IsString (t0 Char))
      arising from the literal ‘" \n\
                                \\r"’
    The type variable ‘t0’ is ambiguous
    Note: there are several potential instances:
      instance (a ~ Data.ByteString.Internal.ByteString) =>
               Data.String.IsString
                 (attoparsec-0.12.1.6:Data.Attoparsec.ByteString.Internal.Parser a)
        -- Defined in ‘attoparsec-0.12.1.6:Data.Attoparsec.ByteString.Char8’
      instance Data.String.IsString (dlist-0.7.1.1:Data.DList.DList Char)
        -- Defined in ‘dlist-0.7.1.1:Data.DList’
      instance Data.String.IsString [Char] -- Defined in ‘Data.String’
    In the second argument of ‘elem’, namely
      ‘" \n\
       \\r"’
    In the first argument of ‘dropWhile’, namely
      ‘(`elem`
        " \n\
        \\r")’
    In the first argument of ‘(.)’, namely
      ‘dropWhile
         (`elem`
          " \n\
          \\r")’

```
