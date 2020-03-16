From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] Minor module improvements
Date: Mon, 16 Mar 2020 20:47:00 +0000
Message-ID: <82751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82751
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Some tiny improvements to the module system:
- Removing `_module` from the evaluation result, this will be very useful for https://github.com/NixOS/nixpkgs/pull/82743, as it means that people won't have to filter out that key manually from every submodule that's used.
- Improving one error message
- Fixing another error message

Ping @roberth

Previous discussion regarding the removal of `_module` is in https://github.com/NixOS/nixpkgs/pull/82461#discussion_r392178468, where @roberth mentioned that he uses it for debugging sometimes. This could still be exposed via an explicit and non-module-internal option specifically for NixOS modules though.

###### Things done

- [x] Implemented tests for the error message bits
- [x] Successfully evaluated my system configs with the `_module` change

---
GitHub: https://github.com/NixOS/nixpkgs/pull/82751
base-commit: 8d985cb9ba7dcb9563c007adfe2529c62a18ee8a
