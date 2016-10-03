From: "ericsagnes" <ericsagnes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/59] Reworking test infrastructure
Date: Mon, 03 Oct 2016 14:36:57 +0000
Message-ID: <18142.c251122764@nixpkgs.nixlore.dev>
In-Reply-To: <18142@nixpkgs.nixlore.dev>
References: <18142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18142#issuecomment-251122764
X-GitHub-Login: ericsagnes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hm, I missed the fact that this turns tests into modules. Not sure if that's an improvement, because currently you can just do nix-build nixos/tests/simple.nix -A test, which won't work on modules.

It does not really turn tests into modules, it just ties the tests to their related modules with the `meta.tests` attribute.

There are a few ways to run the tests tied to modules with this PR:
- The usual `nix-build` + `release.nix` attribute path:

  ```
  nix-build -A tests.module.panamax ./nixos/release.nix
  ```
- using `nix-run-test` + path to the test file:

  ```
  nix-run-test nixos/tests/simple.nix
  ```
- using `nix-build` + path to the test file

  ```
  nix-build -E "with import <nixpkgs/lib/testing> {}; callTest ./nixos/tests/simple.nix"
  ```
The third notation is slightly long to type, so that motivated the introduction of `nix-run-test`.
On the other side, this PR introduce the ability to run a test file located in any directory. (current tests have a relative import to `make-test.nix` that make them very hard to move)
