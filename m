From: "nckx" <nckx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] util-linux: subsitute /run/current-system/sw/bin for hard-coded /{,s}bin
Date: Tue, 30 Dec 2014 03:45:22 +0000
Message-ID: <5505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5505
X-GitHub-Login: nckx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently, rtcwake -m off doesn't work at all, since /sbin/shutdown is missing. Creating a circular dependency on its provider (systemd) for this just isn't worth the trouble, so take the straightforward way out.

One could easily make the argument that rtcwake wants to shut down the _currently running system_, and that the correct API for that _is_ in fact /run/current-system. And it makes a very tempting sort of sense.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/5505
base-commit: 6dc71c19b0b5e231ff173b15c77d72920eeedba3
