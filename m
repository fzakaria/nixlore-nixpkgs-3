From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pkgs.nixosTests doesn't make sense
Date: Thu, 15 Nov 2018 01:56:47 +0000
Message-ID: <50301.c438887497@nixpkgs.nixlore.dev>
In-Reply-To: <50301@nixpkgs.nixlore.dev>
References: <50301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/50301#issuecomment-438887497
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So the idea is: you need to test what actually happens, but with which `nixpkgs`?

The objective is:
 * When you invoke `nix-build nixos/tests/foo.nix`, then it'll default to importing `../..`.
 * When you invoke `nix-build nixos/release.nix -A tests.foo`, then it'll default to, in `nixos/release.nix`, importing `./..` and using it in `tests.foo` (and using the same import for all tests if you `-A tests`, even though that's likely to fail because lots of tests are broken).
 * When you invoke `nix-build -E '(import <nixpkgs> { overlays = [ ./overlay.nix ]; }).foo.tests`, it'll defer to `nixosTests.foo` (from the same `nixpkgs`), which will call the test with the same overlay'd `nixpkgs`.

Before https://github.com/NixOS/nixpkgs/commit/83b27f60ceff23967e477c90bef8e78cc96d50a2 there were two imports of `nixpkgs` per test, independently from how they were invoked: one for the tools used by `make-test.nix` and one for the test itself. After that commit, there's only the `nixpkgs` import used by the test itself remaining. Once this issue will be fixed, there should remain no `nixpkgs` import, except if no `pkgs` argument is passed to the test in which case it'll default to importing `../..`.

Does that sound good to you? :)
