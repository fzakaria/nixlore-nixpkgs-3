From: "naderhaj" <naderhaj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.cvxopt: fix darwin build with clang 23
Date: Thu, 31 Dec 2026 10:12:44 +0000
Message-ID: <608318.r6572956691@nixpkgs.nixlore.dev>
In-Reply-To: <608318@nixpkgs.nixlore.dev>
References: <608318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608318#pullrequestreview-6572956691
X-GitHub-Login: naderhaj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I built on `aarch64-darwin`. I tested on master, I think this PR could be closed the same fix already landed in #609197.

```
$ git log --oneline -1 04213101c2b4
04213101c2b4 python3Packages.cvxopt: fix build on darwin   # #609197, merged 2026-12-30

$ git diff 04213101c2b4~1 04213101c2b4 -- pkgs/development/python-modules/cvxopt/default.nix
+  // lib.optionalAttrs effectiveStdenv.hostPlatform.isDarwin {
+    # clang 23 makes -Wincompatible-pointer-types an error
+    # src/C/umfpack.c passes Py_ssize_t* (long*) where UMFPACK wants int64_t* (long long*)
+    NIX_CFLAGS_COMPILE = "-Wno-error=incompatible-pointer-types";

# master (7049159d32b1), clang 23.1.7
$ nix-build -A python3Packages.cvxopt
/nix/store/y6zzmz01m333d0sgcqm5r4ij28cr96gy-python3.14-cvxopt-1.3.3
Ran 40 tests in 2.795s
OK (skipped=6)
```
