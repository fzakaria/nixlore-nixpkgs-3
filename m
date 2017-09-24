From: "Danylo Hlynskyi" <abcz2.uprola@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] salt: fix patch once more, now using EAFP
Date: Sun, 24 Sep 2017 05:28:44 +0000
Message-ID: <29723.patch.a0e49543f02e@nixpkgs.nixlore.dev>
In-Reply-To: <29723@nixpkgs.nixlore.dev>
References: <29723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29723/commits/a0e49543f02e8d8bea14c6f0b379eb5424aad916
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes https://github.com/NixOS/nixpkgs/pull/29020

Patch introduced in PR #29020 was OK when installing salt on NixOS, but on Linux
behavior was switched to less pure variant. Here I'm returning back original
behavior (use hardcoded path to `libcrypto` by default), but don't disallow dynamic
library lookups (which was essential for `salt-ssh`).

"Easier to Ask Forgiveness than Permission" principle at work.
---
 .../admin/salt/fix-libcrypto-loading.patch    | 20 ++++++++++---------
 1 file changed, 11 insertions(+), 9 deletions(-)

diff --git a/pkgs/tools/admin/salt/fix-libcrypto-loading.patch b/pkgs/tools/admin/salt/fix-libcrypto-loading.patch
index f7560b1fc56d..e71a3963efdd 100644
--- a/pkgs/tools/admin/salt/fix-libcrypto-loading.patch
+++ b/pkgs/tools/admin/salt/fix-libcrypto-loading.patch
@@ -1,14 +1,16 @@
 diff --git a/salt/utils/rsax931.py b/salt/utils/rsax931.py
-index f827cc6db8..b728595186 100644
+index b7ecfcd..301c7b5 100644
 --- a/salt/utils/rsax931.py
 +++ b/salt/utils/rsax931.py
-@@ -47,6 +47,9 @@ def _load_libcrypto():
+@@ -44,8 +44,11 @@ def _load_libcrypto():
+             # two checks below
+             lib = glob.glob('/opt/local/lib/libcrypto.so*') + glob.glob('/opt/tools/lib/libcrypto.so*')
              lib = lib[0] if len(lib) > 0 else None
-         if lib:
-             return cdll.LoadLibrary(lib)
-+        else:
-+            return cdll.LoadLibrary('@libcrypto@')
-+
+-        if lib:
+-            return cdll.LoadLibrary(lib)
++        try:
++            return cdll.LoadLibrary("@libcrypto@")
++        except OSError:
++            if lib:
++                return cdll.LoadLibrary(lib)
          raise OSError('Cannot locate OpenSSL libcrypto')
- 
- 
