From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] fcron module: fix use with hardlink-optimized store
Date: Mon, 09 Oct 2017 21:53:20 +0000
Message-ID: <30261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30261
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes an issue with the same symptoms as https://github.com/NixOS/nixpkgs/issues/25072 when the nix store is optimized with hardlinks.

fcron apparently checks for security reasons that the file isn't hardlinked anywhere when reading it, according to fcron's source code, subs.c:151 on commit 7afed73.

So the solution is to just pass it via stdin.

Tested by hand via `disabledModules` and import of the updated module file on an up-to-date 17.09.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/30261
base-commit: 7002ca7e1ca74ad2ba07a7dcfc68a92b7ea9546c
