From: "fabianhjr" <fabianhjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskellPackages.idris broken after megaparsec update
Date: Sun, 18 Aug 2019 19:37:41 +0000
Message-ID: <53406.c522349143@nixpkgs.nixlore.dev>
In-Reply-To: <53406@nixpkgs.nixlore.dev>
References: <53406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53406#issuecomment-522349143
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This issue seems to have reappeared with idris-1.3.2 and it is marked as broken on nixos-unstable.

`include megaparsec-6.5.0-vXD8JMWuarA2uY8JYWia3`

```
src/Idris/Parser/Stack.hs:65:51: error:
    Not in scope: type constructor or class ‘P.ParseErrorBundle’
    Module ‘Text.Megaparsec’ does not export ‘ParseErrorBundle’.
   |
65 | newtype ParseError = ParseError { unParseError :: P.ParseErrorBundle String Void }
   |                                                   ^^^^^^^^^^^^^^^^^^

src/Idris/Parser/Stack.hs:68:30: error:
    Not in scope: ‘P.bundleErrors’
    Module ‘Text.Megaparsec’ does not export ‘bundleErrors’.
   |
68 | parseError = NonEmpty.head . P.bundleErrors . unParseError
   |                              ^^^^^^^^^^^^^^

src/Idris/Parser/Stack.hs:70:37: error:
    Not in scope: type constructor or class ‘P.PosState’
    Perhaps you meant ‘P.State’ (imported from Text.Megaparsec)
    Module ‘Text.Megaparsec’ does not export ‘PosState’.
   |
70 | parseErrorPosState :: ParseError -> P.PosState String
   |                                     ^^^^^^^^^^
[...]
```
