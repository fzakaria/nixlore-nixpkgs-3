From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] Revert grub update, grub 2.04 -> 2.02
Date: Tue, 21 Apr 2020 17:55:50 +0000
Message-ID: <85704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85704
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
This was already done for 19.09 (see https://github.com/NixOS/nixpkgs/commit/862f05cb00da70f86705ec6c70c2efb2fcd02e60 and parent) since Grub 2.04 seemed to cause problems for some people: https://github.com/NixOS/nixpkgs/issues/61718. This revert apparently never went into master though, so both 20.03 and master currently still use Grub 2.04. @emptyflask reported that they got hit by this issue when updating to 20.03. So let's revert it until we know more about it before we break more boot loaders.

Needs to be backported.

Ping @gnidorah @worldofpeace @disassembler @lheckemann

---
GitHub: https://github.com/NixOS/nixpkgs/pull/85704
base-commit: e7593313a62984ee2fd9b12f60fbb1e008f2ada5
