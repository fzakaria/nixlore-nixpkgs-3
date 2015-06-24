From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] compcert: 2.4 -> 2.5
Date: Wed, 24 Jun 2015 21:05:06 +0000
Message-ID: <8491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8491
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also adds an option to install the Coq library.

And make sure that, on linux-x86_64, CompCert comes with 32-bit tooling (standard header files, libc). Otherwise, compiling with CompCert often results in:

```
/nix/store/…-glibc-2.21/include/gnu/stubs.h:7:27: fatal error: gnu/stubs-32.h: No such file or directory
```

Tested on linux-x86_64.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/8491
base-commit: 6a3b25dbd3e1f3a7257bc34e97d51254392484c2
