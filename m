From: "pmiddend" <pmiddend@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: brick_0_28 fails because of wrong vty dependency
Date: Wed, 18 Oct 2017 14:28:24 +0000
Message-ID: <30538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30538
X-GitHub-Login: pmiddend
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I have a package that depends on brick_0_28. brick_0_28, however, fails to build because of the following error:

    Setup: Encountered missing dependencies:
    vty >=5.18.1

There seems to be vty_5_18_1, but it's not used in the derivation for brick_0_28. 

### Steps to reproduce

Installing brick_0_28 should suffice.

## Technical details

* System: 18.03pre117327.3fe7cddc30 (Impala)
* Nix version: nix-env (Nix) 1.11.15
* Nixpkgs version: "18.03pre118082.00e56fbbee"
* Sandboxing enabled: false

---
GitHub: https://github.com/NixOS/nixpkgs/issues/30538
