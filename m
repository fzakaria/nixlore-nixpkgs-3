From: "aforemny" <aforemny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Disable tests in Elm
Date: Mon, 12 Aug 2013 09:56:51 +0000
Message-ID: <824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/824
X-GitHub-Login: aforemny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Elm does not serve any tests besides a test that always fails. Additionally, even calling this fails since no executable is created.

The relevant lines from the build log are:

> Building Elm-0.9.0.1...
> Preprocessing test suite 'test-elm' for Elm-0.9.0.1...
> [1 of 1] Compiling Everything       ( tests/Everything.hs, dist/build/test-elm/test-elm-tmp/Everything.o )
> Warning: output was redirected with -o, but no output will be generated
> because there is no Main module.
> 
> running tests
> Running 1 test suites...
> Setup: Error: Could not find test program "dist/build/test-elm/test-elm". Did
> you build the package first?
> builder for `/nix/store/m01c1jnyi5098fb1v7ag5pjv6y0nmrpy-haskell-Elm-ghc7.6.3-0.9.0.1.drv' failed with exit code 1
> error: build of`/nix/store/m01c1jnyi5098fb1v7ag5pjv6y0nmrpy-haskell-Elm-ghc7.6.3-0.9.0.1.drv' failed

---
GitHub: https://github.com/NixOS/nixpkgs/pull/824
base-commit: 339e1d94c65def31998f746fa27f5a11b2bd2c3f
