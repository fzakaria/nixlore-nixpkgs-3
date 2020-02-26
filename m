From: "tilpner" <tilpner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/version: validate system.stateVersion
Date: Wed, 26 Feb 2020 18:37:33 +0000
Message-ID: <81135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81135
X-GitHub-Login: tilpner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Stripped down #80907 to validate only.

###### Things done

Correctly invalid (on branch nixos-20.03):

- "19", "19.3"
- "unstable", "nixos-unstable", "nixos.unstable"
- "19.04"

Questionably invalid (on branch nixos-20.03):

- "20.09": future value, not used yet, but there might still be reason for setting this

Correctly valid:

- "19.03"
- "16.09"

Incorrectly valid:

- "xy.03"

###### Open questions

- Is this the right place to encode how NixOS versions look like?
- Should future NixOS versions be valid?

---
GitHub: https://github.com/NixOS/nixpkgs/pull/81135
base-commit: 2dff70f0f3016d675852dc05bfbfe572c2628d0c
