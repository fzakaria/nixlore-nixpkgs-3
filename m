From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Fix services that have TimeoutStartSec=0
Date: Sat, 03 Nov 2018 17:35:01 +0000
Message-ID: <49700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/49700
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

`TimeoutStartSec = 0` is likely wrong, it doesn't make much sense to expect that the service starts in 0 time. Perhaps `infinite` was meant?

Units we know we should investigate and fix:

* [`osquery`](https://github.com/NixOS/nixpkgs/commit/53426f6cb93f3fbaa2ad974659da271d08ea0594#diff-3da89d7acc8c0d15f621020b373fc492R81)
* [`consul`](https://github.com/NixOS/nixpkgs/commit/9ce0c1cb71138d0bb9f8ea314e65f084bb5095a1#r23138805)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/49700
