From: "ellis" <ellis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] patch Qt to use XDG_CONFIG_DIRS in QSettings
Date: Wed, 15 Apr 2015 17:25:37 +0000
Message-ID: <7395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7395
X-GitHub-Login: ellis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a little hack to let `QSettings` use the directories in `$XDG_CONFIG_DIRS`.  Currently, `QSettings` only checks `$XDG_CONFIG_HOME` and `/nix/store/*-qt-5*/etc/xdg`.  This is a problem, because it means that Qt software can't find system-wide configuration files.  As an example, it blocked me from adding lxqt expressions, because lxqt can't run without the system-wide configuration files.

It's not a pretty hack, but it's minimal, so I'm quite confident that it doesn't introduce any bugs.  I'll try to submit a more elegant (but much larger) patch upstream, where I can get feedback from people who can evaluate for possible side-effects.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/7395
base-commit: 2bc813dc5c19fde9a1842293994e2275cec7d6ff
