From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] qt5: remove references to /usr/{share,lib}/X11/locale/
Date: Sat, 02 Aug 2014 20:06:35 +0000
Message-ID: <3438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3438
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Qt5 currently hardcodes /usr/{share,lib}/X11/locale/. Fix it to use
paths from the nix store. Qt4 is unaffected.

This fixes a startup warning for applications built with qt5 (e.g. qtcreator, shotcut):

  Qt Warning: Could not find a location of the system's Compose files. Consider setting the QTCOMPOSE environment variable.

---

There are very few packages using qt5 in nixpkgs, so maybe we can merge this directly to master?

---
GitHub: https://github.com/NixOS/nixpkgs/pull/3438
base-commit: 141b69415cc6b52472e8ccac39bd5e5ca41e9463
