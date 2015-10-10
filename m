From: "Mathnerd314" <Mathnerd314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] mesa_noglu: Bump LLVM version
Date: Sat, 10 Oct 2015 13:04:09 +0000
Message-ID: <10304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10304
X-GitHub-Login: Mathnerd314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently the gnome3 x86 test is failing, most likely due to the following line:

```
gnome-session[939]: LLVM ERROR: Do not know how to split the result of this operator!
```

This is due to LLVM not correctly detecting QEMU's CPU features: https://llvm.org/bugs/show_bug.cgi?id=23201
The referenced commits are included in LLVM 3.7 so updating mesa's LLVM should fix it.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/10304
base-commit: 70bb55536898a20d81fa2a10ef9ac80e42d417ac
