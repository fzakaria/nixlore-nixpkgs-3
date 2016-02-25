From: "lsix" <lsix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] pythonPackages.sqlalchemy: follows upstream, use "sqlalchemy7" for lecagy
Date: Thu, 25 Feb 2016 14:32:38 +0000
Message-ID: <13448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13448
X-GitHub-Login: lsix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Things done:
- [x] Tested via `nix.useChroot`.
- [x] Built on platform(s): x86_64-linux.
- [ ] Tested compilation of all pkgs that depend on this change.
- [ ] Tested execution of binary products.
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).
###### Extra

I still miss a rebuild of all the derivations that depend on `sqlalchemy`, which could make sense before merging that.

Feedbacks welcome to validate that it is preferable to call `sqlalchemy` the most up to date branch and keep legacy releases with distinct names for those who need it.

---

_Please note, that points are not mandatory._

This makes pythonPackages.sqlalchemy the most up to date revision (it
was called sqlalchemy_1_0 before), and maintains the various “legacy”
versions available as pythonPackages.sqlalchemyX for X in {7,8,9}.

All derivations that required `sqlalchemy_1_0` now require `sqlalchemy`
while those that required `sqlalchemy` now require `sqlalchemy7`.

The derivations are not changed, only the attribute names they are
bound to.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/13448
base-commit: 04422bb3ca8f1c09ac45817f6926199f9bfbf84f
