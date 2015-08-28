From: "benley" <benley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] vimproc: Fix when run on non-NixOS linux distros
Date: Fri, 28 Aug 2015 05:07:54 +0000
Message-ID: <9486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9486
X-GitHub-Login: benley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Prior to this change, if there exists a /lib_/ld-linux_.so.2 on a system, vimproc will try to load vimproc_linux64.so or vimproc_linux32.so instead of vimproc_unix.so, which is what nix actually builds.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/9486
base-commit: 7f3566da8a74bcb013503c7439d8ec9568b6d8b8
