From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Revert "Merge pull request #54980 from danbst/etc-relative"
Date: Thu, 28 Feb 2019 05:47:34 +0000
Message-ID: <56507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56507
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 0b91fa43e40c121ff4682256aa46a425c984da6c, reversing
changes made to 183919a0c072061b98ebe9fca2e899ade871ff1c.

###### Motivation for this change

https://github.com/NixOS/nixpkgs/issues/56278
https://github.com/NixOS/nixpkgs/pull/54980#issuecomment-466224732
https://github.com/NixOS/nixpkgs/pull/54980#issuecomment-466504857
https://discourse.nixos.org/t/nixos-rebuild-switch-upgrade-error-directory-contains-user-files-symlinking-may-fail/2266

The `isStatic` check now doesn't work, which leads to warnings

---
GitHub: https://github.com/NixOS/nixpkgs/pull/56507
base-commit: 5dee926eb9f53b3e6990a528da30006fe2a6b931
