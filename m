From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: wrapQtAppsHook stopped wrapping symlinks
Date: Fri, 20 Sep 2019 22:49:17 +0000
Message-ID: <69171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/69171
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
https://github.com/NixOS/nixpkgs/pull/68513/commits/e55db0759c42cae9b9b8784dec386ff0b1abbc11 added `-type f` to the find call.
This prevents things in the `targetDirectories` that are symlinks from being wrapped.
Noticed this during office-hours when `zoom-us` wasn't wrapped anymore.

We should add some code like there is in `wrapGAppsHook`
https://github.com/NixOS/nixpkgs/blob/444597102572092c8ed50f33f0f08c7b4da9c6ec/pkgs/build-support/setup-hooks/wrap-gapps-hook.sh#L60
or revert the `-type f`.

**To Reproduce**
Steps to reproduce the behavior:
1. symlink a binary into `$out/bin` or `$out/libexec`
2. build the thing and notice the binary isn't wrapped.

---

@bjornfor  @ttuegel

---
GitHub: https://github.com/NixOS/nixpkgs/issues/69171
