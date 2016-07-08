From: "anderslundstedt" <anderslundstedt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos: fix avahi connectivity for shairport-sync module
Date: Fri, 08 Jul 2016 13:33:54 +0000
Message-ID: <16799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16799
X-GitHub-Login: anderslundstedt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The shairport-sync service currently fails to start with the error

`shairport avahi_entry_group_new failed`

This problem seems to have been introduced by cdd7310a503481e3c40266be45b6b8256d95ecbd. After some trial and error I concluded that the attached commit is a minimal fix.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/16799
base-commit: f313f9356c380c7613ab4597562412e92c0bdbd1
