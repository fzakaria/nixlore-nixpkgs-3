From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Issue 8152 - Reduce number of attribute set created by replaceChars.
Date: Mon, 13 Jul 2015 21:51:58 +0000
Message-ID: <8806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8806
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This patch reduce the number of attribute sets created by `replaceChars` by replacing the `fold` logic into a `findFirst`, and check if there is any results instead of creating a default one.

Note that this implies that we are using `replaceChars` over ~270000 characters, which is probably another issue on its own.

see https://github.com/NixOS/nixpkgs/issues/8152#issuecomment-121069562 .

@edolstra , merging?

---
GitHub: https://github.com/NixOS/nixpkgs/pull/8806
base-commit: 7e3c95a0b813394b1a41b73e078d3ffd9e951979
