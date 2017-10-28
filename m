From: "bgamari" <bgamari@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Derivation platform checking compares against wrong machine
Date: Sat, 28 Oct 2017 16:38:54 +0000
Message-ID: <30902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30902
X-GitHub-Login: bgamari
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

The logic in `pkgs/stdenv/generic/check-meta.nix` for checking the `meta.platforms` attribute currently compares `meta.platforms` against the `stdenv.system` attribute. In my cross-compilation environment `stdenv.system` is the double of my build platform, `x86_64-linux`.

It seems to me like this should rather be compared against `stdenv.hostPlatform.system`. Unfortunately, this attribute has slightly different semantics than `stdenv.system`. For instance, in the case of `armv7l-hf-multiplatform` it is `arm-linux` whereas the value expected by `uboot` is something like `armv7l-linux`. 

How much detail should `meta.system` capture?

Pinging @Ericson2314.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/30902
