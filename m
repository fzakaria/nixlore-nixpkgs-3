From: "ftrvxmtrx" <ftrvxmtrx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] androidndk: fix make-standalone-toolchain.sh helper script
Date: Thu, 25 Sep 2014 10:05:09 +0000
Message-ID: <4268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4268
X-GitHub-Login: ftrvxmtrx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The script does a copy of a toolchain and then rearranges files a bit.
The problem is that these files have the same permissions (read-only)
as installed ones. The patch fixes the problem by changing permissions
of the copy before doing anything else.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/4268
base-commit: 711d67263a470875e2d221c68d0df40529b72eb4
