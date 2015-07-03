From: "datakurre" <datakurre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] emacs: fix to use \${gettext}/share/locale/locale.alias
Date: Fri, 03 Jul 2015 00:23:36 +0000
Message-ID: <8610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8610
X-GitHub-Login: datakurre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure if this is the right or best way.

The fixed issue is that lisp/international/mule-cmds.el contains hardcoded path to /usr/share/locale/locale.alias causing emacs to not build (at least) on darwin with chroot / sandbox enabled.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/8610
base-commit: c5245300e214188cf072594f8f3fe64d69da07ba
