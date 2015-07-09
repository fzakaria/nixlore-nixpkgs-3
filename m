From: "KaiSforza" <KaiSforza@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] mercurial: Move hg-git support to mercurialFull
Date: Thu, 09 Jul 2015 22:43:14 +0000
Message-ID: <8730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8730
X-GitHub-Login: KaiSforza
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hg-git and dulwich do not build on darwin, making the changes introduced
in 922c555 disable any package that depends on mercurial on darwin.

Instead of requiring this in the main mercurial package it has been
moved to the mercurialFull package, a more feature complete version of
mercurial.

Fixes #8728

---
GitHub: https://github.com/NixOS/nixpkgs/pull/8730
base-commit: 9395a4c645530d17e21b76f46384954d2417a668
