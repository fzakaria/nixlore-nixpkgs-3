From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] trivial-builders: Sanitize derivation name
Date: Tue, 14 Apr 2020 22:36:45 +0000
Message-ID: <85255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85255
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
This then supports using functions like writeShellScriptBin with script names
that would be invalid as derivation names, which was desired by a user on IRC.

Assuming `sanitizeDerivationName` as introduced in https://github.com/NixOS/nixpkgs/pull/83241 is correct (which I'm pretty sure it is, comes with covering tests), this change will be fully backwards compatible without any rebuilds.

An alternative would be to use `sanitizeDerivationName` in `mkDerivation` directly, but that might influence performance a bit too much for not much of a benefit. This is much more useful for these trivial builders, which especially don't support changing the derivation name on its own.

###### Things done

- [x] Made sure a simple `writeShellScriptBin "{^_^}"` newly works after this commit

---
GitHub: https://github.com/NixOS/nixpkgs/pull/85255
base-commit: e27369fbe667c9a295ae7e7b348db929b1438908
