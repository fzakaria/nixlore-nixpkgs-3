From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Fix #7272 - Allow users to override importsArgs in eval-config.nix.
Date: Tue, 21 Jul 2015 21:06:44 +0000
Message-ID: <8932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8932
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These changes renames the `lib.evalModules` argument attribute from `specialArgs` into `importsArgs`, to represent the actual use of this argument.  Also, this change modify nixos `lib/eval-config.nix` to expose this argument and to use it to override the default set of arguments defined in this file.

This would solve the issue #7272, by renaming `extraArgs` into `importsArgs`.  The difference between the 2 arguments is that `extraArgs` is now evaluated as `_module.args`, and `importsArgs` is for arguments which are used for the resolution of `imports` attributes value.

cc @edolstra , @shlevy

---
GitHub: https://github.com/NixOS/nixpkgs/pull/8932
base-commit: 9395a4c645530d17e21b76f46384954d2417a668
