From: "ambrop72" <ambrop72@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] sudo: Fix build and nondeterminism with rundir and vardir.
Date: Tue, 24 Jun 2014 23:01:25 +0000
Message-ID: <3075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3075
X-GitHub-Login: ambrop72
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The sudo configure script will check for the existence of some directories on the system to determine what to use (rundir, vardir). Further, make install will attempt to mkdir those directories that it chose. This causes a build failure when sudo is being built outside chroot.

This commit:
- Tells sudo what to use as rundir and vardir so it doesn't perform nondeterministic checks (same dirs as Gentoo uses).
- Removes the mkdir commands.

I've confirmed it builds and the system boots but not much more. Those directories aren't created automatically on boot, maybe they should be. I also haven't checked if different directories are needed on non-Linux systems.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/3075
base-commit: 429bdef9bdb34d22ddda2d4291c0ba8adbd7e7c2
