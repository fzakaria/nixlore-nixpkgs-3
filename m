From: "Davorak" <Davorak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Wrapper package needed for haskell package hint
Date: Mon, 18 Mar 2013 23:14:59 +0000
Message-ID: <395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/395
X-GitHub-Login: Davorak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The hint library is a wrapper around the GHC api and allows the evaluation of Haskell expressions at run time. Just like ghc and ghci need a wrapper[1] package to correctly access other installed Haskell packages at runtime so does the hint package and its dependancies.

A few of the dependent packages effected include
- diagrams-builder
- BlogLiterately-diagrams -- markdown system with inline diagrams
- mueval -- Sandbox haskell expressions to evaluate

Other reverse dependancies can be found at:
http://packdeps.haskellers.com/reverse/hint

[1] https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/compilers/ghc/wrapper.nix

---
GitHub: https://github.com/NixOS/nixpkgs/issues/395
