From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Qt 5 setup hook sets -fPIC which can break builds
Date: Sat, 20 Aug 2016 10:48:58 +0000
Message-ID: <17862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17862
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

At [this line of code](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/libraries/qt-5/5.5/qtbase/setup-hook.sh#L65) we add `-fPIC` flag to `NIX_CFLAGS_COMPILE`, causing it to apply to all compiled builds unconditionally. This breaks build of new VirtualBox because it tries to build kernel modules, which shouldn't have `-fPIC` applied. It can be disabled by setting `NIX_QT_PIC` but the name seems to convey that this is a guard against adding it several times, not a disable flag. But the bigger question is -- why is it there at all? It's strange to have a compile flag inserted like this.

cc @ttuegel

---
GitHub: https://github.com/NixOS/nixpkgs/issues/17862
