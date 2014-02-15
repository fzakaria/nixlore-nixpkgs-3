From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] glib: Enable make check
Date: Sat, 15 Feb 2014 18:17:41 +0000
Message-ID: <1753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1753
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Glib tests needed TZDIR set for gdatetime.c test, then the lib path for finding libgcc_s, and the path to libglib .so (don't know exactly why make didn't peek it automatically, shouldn't be an upstream issue).
Only one test remaining due to https://bugzilla.gnome.org/show_bug.cgi?id=724412 : they create temp files in $HOME/.cache , hope that gets fixed upstream.
I'm not sure if buildInputs is the right place for tzdata.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/1753
base-commit: 5729457d50350fae4c2a0426e7e7574cc6a2b5d4
