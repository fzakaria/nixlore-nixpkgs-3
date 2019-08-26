From: "vikanezrimaya" <vikanezrimaya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: clucene_core_2 fails to cross-compile
Date: Mon, 26 Aug 2019 14:25:35 +0000
Message-ID: <67505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/67505
X-GitHub-Login: vikanezrimaya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
clucene_core_2 fails to cross-compile with some weird errors.

**To Reproduce**
Steps to reproduce the behavior:
`nix-build '<nixpkgs>' --arg crossSystem '{ system = "armv7l-linux"; }' --arg system builtins.currentSystem -A clucene_core_2 `

**Expected behavior**
clucene_core_2 builds

**Screenshots**
n/a

**Additional context**
It's a dependency of dovecot, though an optional one. I was able to compile dovecot without it by using overrideAttrs. The library seems to provide full-text search capabilities to Dovecot.

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.62, NixOS, 19.09pre190102.8b56d205b2e (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2.2`
 - channels(root): `"cleveca22, nixos-19.09pre190102.8b56d205b2e"`
 - channels(kisik21): `"home-manager"`
 - nixpkgs: `/home/kisik21/Projects/nixpkgs`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
 - clucene_core_2
 - dovecot
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/67505
