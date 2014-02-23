From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] Restart nscd (if running) when interface comes up
Date: Sun, 23 Feb 2014 03:08:52 +0000
Message-ID: <1814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1814
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

DNS entries can become stale when switching networks. We need to invalidate nscd's hosts cache when a new network (interface) comes up. The simplest way to do this on NixOS is to simply restart the nscd service. This is what other distros running NetworkManager do; see e.g. http://lists.freedesktop.org/archives/systemd-devel/2012-April/004877.html

---
GitHub: https://github.com/NixOS/nixpkgs/pull/1814
base-commit: a131bf9be71110d6cd9934dd9169328b4701f0fa
