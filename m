From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Using systemd snapshots in nixos-rebuild
Date: Thu, 14 Jan 2016 21:16:20 +0000
Message-ID: <12393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12393
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When nixos-rebuild fails there are two major sources of non-atomicity (and we should stop telling people nixos-rebuild is atomic):
1. The systemd runtime state: i.e. 2 services need to start. One is started, then for some reason rebuild is interrupted. The final state is that the one service is still running, while it should be stopped if rebuild is interrupted.
2. The system activation: that's not something we're going to fix in any way because it's a bunch of scripts.

For what concerns the systemd state however, systemd offers snapshots: http://www.freedesktop.org/software/systemd/man/systemd.snapshot.html .

Would this be a good option for improving atomicity and simplifying nixos-rebuild ? cc @edolstra

---
GitHub: https://github.com/NixOS/nixpkgs/issues/12393
