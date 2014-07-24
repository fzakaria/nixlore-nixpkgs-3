From: "aavogt" <aavogt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: doctest-haskell wrapper
Date: Thu, 24 Jul 2014 19:38:53 +0000
Message-ID: <3363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3363
X-GitHub-Login: aavogt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

doctest-haskell doesn't know about extra packages installed like ghc/ghci etc. do. This wrapper makes a bin/doctest-wrapper that knows about them:

```
{ stdenv, makeWrapper, doctest, ghc }:
stdenv.mkDerivation {
  name = "doctest-wrapper";
  buildInputs = [makeWrapper];
  propagatedBuildInputs = [doctest ghc];
  unpackPhase = "true";
  inherit doctest;
  installPhase = ''
    runHook preInstall
    mkdir -p $out/bin
    makeWrapper $doctest/bin/doctest $out/bin/doctest-wrapper --add-flags "\$(${ghc.GHCGetPackages} ${ghc.version} \"\$(dirname \$0)\")"
  '';
}
```

as with ghc, should this wrapper be called doctest?

Another problem is that doctest is sometimes used with a `Test.DocTest.doctest :: [String] -> IO ()`. Those extra flags aren't added there, so maybe they should be added at some other point?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/3363
