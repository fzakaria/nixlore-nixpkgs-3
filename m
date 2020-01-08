From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixosTests.buildbot: Test does not evaluate
Date: Wed, 08 Jan 2020 11:07:56 +0000
Message-ID: <77309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/77309
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

On current master (d1dbdf0bf4b75a69e4f10b945a3007ce61df3af8) the buildbot test does not evaluate:

```bash
$ nix-build nixos/tests/buildbot.nix 
trace: warning: In file /home/tfc/src/nixpkgs/nixos/modules/services/continuous-integration/buildbot/master.nix
a list is being assigned to the option config.users.groups.
This will soon be an error as type loaOf is deprecated.
See https://git.io/fj2zm for more information.
Do
  users.groups =
    { unnamed = {...}; ...}
instead of
  users.groups =
    [ { name = "unnamed"; ...} ...]

error: The option `users.groups.unnamed-3.1.buildbot' defined in `/home/tfc/src/nixpkgs/nixos/modules/services/continuous-integration/buildbot/master.nix' does not exist.
(use '--show-trace' to show detailed location information)
```

**Expected behavior**

The test should work, before it is ported to python for #72828

cc contributers who touched this test in the past: @Ekleog @lopsided98 @nand0p @fpletz

---
GitHub: https://github.com/NixOS/nixpkgs/issues/77309
