From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/16] accounts-daemon service, fix gnome-shell, add libgnomekbd, musicbrainz5, sushi, gnome-contacts
Date: Sun, 06 Apr 2014 22:13:56 +0000
Message-ID: <2153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2153
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For some reason, gnome-shell worked out without gnome-settings-daemon gschemas on my system. After a garbage collect + rebuild, it didn't work anymore. Turned out it was missing gschemas dependency.
The accounts-daemon is used for knowing some user information in gnome-shell, however we should forbid  changing accounts from `gnome-control-center user-accounts`.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/2153
base-commit: 452a1f9318ef3baeb967b648b439e0de10e41b88
