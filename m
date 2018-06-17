From: "timbertson" <timbertson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nix-prefetch-git: fix output `fetchSubmodules` property
Date: Sun, 17 Jun 2018 11:39:38 +0000
Message-ID: <42129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42129
X-GitHub-Login: timbertson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

nix-prefetch-git currently always outputs `fetchSubmodules: true`, because it's testing the length of the literal `"fetchSubmodules"`, not the variable `$fetchSubmodules` (yay for bash).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/42129
base-commit: dfed2a13236c0cc20081729bed898ce26d2cb0ac
