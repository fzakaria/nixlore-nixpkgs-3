From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] nixos: doc: implement #12542
Date: Thu, 06 Sep 2018 19:32:47 +0000
Message-ID: <46193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46193
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

NixOS `documentation` subtree was born out of 2/3s of #12542, this implements the leftover 1/3. This patchset consists of option renames, code movements, a bit of cleanup, and one new assert.

In short, nothing substantial.

This simply makes the `configuration.nix(5)` manual cleaner and the `services.nixosManual` service is now actually a service, not an amalgamation of different things.

###### Known issues

`services.nixosManual.showManual` should be renamed to `services.nixosManual.enable`, but since `services.nixosManual.enable` meant a completely different thing before and there's no `configVersion`-thing yet I left it as is.

###### Things done

- [X] It builds.

Don't merge sooner than 2018-09-09 23:59 UTC.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/46193
base-commit: 9b67908e6799aeb1665f6424f2c3df5352d22aa0
