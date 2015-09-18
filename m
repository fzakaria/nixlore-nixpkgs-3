From: "khumba" <khumba@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] jitsi: fix the system tray icon
Date: Fri, 18 Sep 2015 07:35:33 +0000
Message-ID: <9909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9909
X-GitHub-Login: khumba
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Java's desktop integration on Linux relies on dlopen'ing some libraries (gtk2 or
gnome).  This commit makes Java able to find gtk2, fixing the problem of Jitsi's
system tray icon not appearing.

Tested against release-15.09.  Part of bug #4014.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/9909
base-commit: 6e28b032a5d0d08773ee9f976ef2a0c373a2141c
