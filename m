From: "acowley" <acowley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] llvm_38: update hashes and fix on darwin
Date: Thu, 05 May 2016 22:49:17 +0000
Message-ID: <15252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15252
X-GitHub-Login: acowley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Things done
- Built on platform(s)
  - [ ] NixOS
  - [x] OS X
  - [ ] Linux

---

The hashes for libc++ and libc++abi were wrong.

There was also an incompatibility with nixpkgs on darwin which is now
weakly worked around: the "os_trace" macro changed definition in the OS
X development SDK since version 10.9 as used by nixpkgs. LLVM 3.8 uses
the new version, which I am temporarily replacing with a printf on
darwin as it is only used in one minor location.

Closes #14542

---
GitHub: https://github.com/NixOS/nixpkgs/pull/15252
base-commit: 9adb332c6d6d14470061e3c08e7662dc71d78c33
