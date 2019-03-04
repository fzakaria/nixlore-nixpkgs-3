From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] zram: revert "change default algorithm to zstd" (19.03)
Date: Mon, 04 Mar 2019 23:36:58 +0000
Message-ID: <56856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56856
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

19.03 default kernel is still 4.14, which doesn't support zstd. So,
zramSwap in current fasion fails on default kernel.

Kernel was revert after my zram-zstd patch landed https://github.com/NixOS/nixpkgs/pull/55092

---
GitHub: https://github.com/NixOS/nixpkgs/pull/56856
base-commit: 48e828aa56124b9fac586b77cc884935471356a8
