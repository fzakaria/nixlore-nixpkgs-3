From: "errge" <errge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] binutils: add amd64 as additional target when on i686-linux
Date: Thu, 22 Aug 2013 16:48:16 +0000
Message-ID: <857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/857
X-GitHub-Login: errge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is _very_ convenient when working on an i686 installation with an amd64 kernel.  I usually do this to make everything small and fast (i686), but occasionally I can still compile stuff to amd64 if the extra registers are needed.  It'd be convenient to use the same binutils tools for those binaries in this case.  This is already like this in Debian, so I don't think we will meet any issues.

Plese note that this may trigger an stdenv rebuild, so you may want to merge it to some other branch than master.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/857
base-commit: eb0aafd4c96a82fcd174f24968a670076f419214
