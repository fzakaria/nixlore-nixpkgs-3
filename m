From: "Aneesh Agrawal" <aneeshusa@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] salt: Prefer to load Nix libcrypto
Date: Wed, 17 Jan 2018 07:45:02 +0000
Message-ID: <33971.patch.df8d2ffe59e1@nixpkgs.nixlore.dev>
In-Reply-To: <33971@nixpkgs.nixlore.dev>
References: <33971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33971/commits/df8d2ffe59e13ad4f56acb9dd3d3ec28074cca79
X-GitHub-Login: aneeshusa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Prefer to load the static Nix version,
but still fallback to the normal loading pathway if needed.

Being more aggressive about using the Nix dependency
improves stability and means Salt works more often,
namely in cases where find_library/LoadLibrary don't work
even though we have the Nix libcrypto available.

We still need to keep the fallback for usage with salt-ssh.
---
 .../admin/salt/fix-libcrypto-loading.patch    | 27 ++++++++++---------
 1 file changed, 14 insertions(+), 13 deletions(-)

diff --git a/pkgs/tools/admin/salt/fix-libcrypto-loading.patch b/pkgs/tools/admin/salt/fix-libcrypto-loading.patch
index f7560b1fc56d..fe35e4bea9e8 100644
--- a/pkgs/tools/admin/salt/fix-libcrypto-loading.patch
+++ b/pkgs/tools/admin/salt/fix-libcrypto-loading.patch
@@ -1,14 +1,15 @@
-diff --git a/salt/utils/rsax931.py b/salt/utils/rsax931.py
-index f827cc6db8..b728595186 100644
---- a/salt/utils/rsax931.py
-+++ b/salt/utils/rsax931.py
-@@ -47,6 +47,9 @@ def _load_libcrypto():
-             lib = lib[0] if len(lib) > 0 else None
-         if lib:
-             return cdll.LoadLibrary(lib)
-+        else:
+diff --git i/salt/utils/rsax931.py w/salt/utils/rsax931.py
+index b7ecfcd0b8..e2727e0b27 100644
+--- i/salt/utils/rsax931.py
++++ w/salt/utils/rsax931.py
+@@ -34,6 +34,10 @@ def _load_libcrypto():
+             os.path.dirname(sys.executable),
+             'libcrypto.so*'))[0])
+     else:
++        try:
 +            return cdll.LoadLibrary('@libcrypto@')
-+
-         raise OSError('Cannot locate OpenSSL libcrypto')
- 
- 
++        except OSError:
++            pass
+         lib = find_library('crypto')
+         if not lib and salt.utils.is_sunos():
+             # Solaris-like distribution that use pkgsrc have
