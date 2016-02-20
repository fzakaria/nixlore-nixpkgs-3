From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] git: fixes references to gettext properly
Date: Sat, 20 Feb 2016 14:51:39 +0000
Message-ID: <13154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13154
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A better implementation of 5273dbf530a1149076cfd22c676b09c5f2627524

Fixes https://github.com/NixOS/nixpkgs/issues/13150

The attached patch removes a whole swath of unnecessary runtime gettext
detection. It also adds gettext on the PATH so that git-rebase can find it.

Built and tested on NixOS. I double-checked the content of git-sh-i18n and ran a `git-rebase` without having gettext available on the PATH.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/13154
base-commit: fd3e02add818d6b4b7b3f225d10bc0f9925f2aaf
