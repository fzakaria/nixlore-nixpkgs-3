From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] emacs: fix doc-view-mode; add support for acl, gpm and aspell (flyspell-mode)
Date: Mon, 18 May 2015 18:22:04 +0000
Message-ID: <7892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7892
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To make `doc-view-mode` work, emacs needs ghostscript on its path. Since it is already a runtime dependency (at least when built with x support), I updated site-lisp to adjust `exec-path`.

`acl` and `gpm` support were added, disabled by default, ready to be enabled by a package override.

cc @chaoflow @lovek323 @the-kenny

---
GitHub: https://github.com/NixOS/nixpkgs/pull/7892
base-commit: 369febb9569bdd3ddb76d8de2db6e27441d13e9f
