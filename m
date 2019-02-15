From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Refactor NixOS test wiring and improve eval efficiency
Date: Fri, 15 Feb 2019 01:52:09 +0000
Message-ID: <55798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55798
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Actionable item from #50301

NixOS could reuse `pkgs` in `pkgs.nixosTest` to achieve an evaluation speedup. I also think we should have some tests that exercise the 'normal' `modules/misc/nixpkgs.nix` functionality, so perhaps `all-tests.nix` should then have access to two runners: an efficient one and a 'standalone' one.

Excerpt from Ekleog comment:

The objective is:
 * When you invoke `nix-build nixos/tests/foo.nix`, then it'll default to importing `../..`.
 * When you invoke `nix-build nixos/release.nix -A tests.foo`, then it'll default to, in `nixos/release.nix`, importing `./..` and using it in `tests.foo` (and using the same import for all tests if you `-A tests`, even though that's likely to fail because lots of tests are broken).
 * When you invoke `nix-build -E '(import <nixpkgs> { overlays = [ ./overlay.nix ]; }).foo.tests`, it'll defer to `nixosTests.foo` (from the same `nixpkgs`), which will call the test with the same overlay'd `nixpkgs`.

For the complete discussion, see #50301

---
GitHub: https://github.com/NixOS/nixpkgs/issues/55798
