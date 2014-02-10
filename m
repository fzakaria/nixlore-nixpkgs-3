From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Further improve `mutableUsers = true`
Date: Mon, 10 Feb 2014 10:53:05 +0000
Message-ID: <1723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1723
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently once user has been created, we don't update any of properties (for example uid) if you change them in your Nix expression.

If we want to fully support stateful way of adding/removing/modifying users, I'd propose the following:
- generate a hash of the attribute set used to configure a user (Does Nix have such function implemented in the language itself?)
- store the hash in user comment
- if hash changes while doing nixos activation, modify the user with new settings

---
GitHub: https://github.com/NixOS/nixpkgs/issues/1723
