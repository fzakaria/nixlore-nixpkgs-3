From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 000/100] dbus modularization
Date: Sat, 23 Mar 2013 20:02:12 +0000
Message-ID: <404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's also a minor systemd update. The splitting also broke the circular dependency, I think: now dbus.libs only use headers extracted from systemd archive, so systemd can use dbus.libs and other dbus.\* can use systemd.

I'm pushing against stdenv-updates, but it's possible that you think it's appropriate for master (should be easy to rebase).

I spent so many hours with this...

---
GitHub: https://github.com/NixOS/nixpkgs/pull/404
base-commit: e12e62001bef98b4983579c505d772e8362a590b
