From: "r-vdp" <ramses@well-founded.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pykeepass: fix tests with pyotp 2.12
Date: Sat, 26 Dec 2026 18:19:38 +0000
Message-ID: <607720.patch.70b802b1ff35@nixpkgs.nixlore.dev>
In-Reply-To: <607720@nixpkgs.nixlore.dev>
References: <607720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607720/commits/70b802b1ff357dc568a9cc57551ad83bae1e06ac
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

pyotp 2.12 rejects the short secret in the test databases.
---
 .../python-modules/pykeepass/default.nix      |  5 ++++
 .../pykeepass/fix-tests-with-pyotp-2.12.patch | 28 +++++++++++++++++++
 2 files changed, 33 insertions(+)
 create mode 100644 pkgs/development/python-modules/pykeepass/fix-tests-with-pyotp-2.12.patch

diff --git a/pkgs/development/python-modules/pykeepass/default.nix b/pkgs/development/python-modules/pykeepass/default.nix
index a8986739b374..952c4ae68a89 100644
--- a/pkgs/development/python-modules/pykeepass/default.nix
+++ b/pkgs/development/python-modules/pykeepass/default.nix
@@ -24,6 +24,11 @@ buildPythonPackage (finalAttrs: {
     hash = "sha256-MGlkpnWTBO7m3u1v8yZiKMtXnEv+rsy6+J1mJILdx0I=";
   };
 
+  patches = [
+    # https://github.com/libkeepass/pykeepass/pull/438
+    ./fix-tests-with-pyotp-2.12.patch
+  ];
+
   build-system = [ setuptools ];
 
   dependencies = [
diff --git a/pkgs/development/python-modules/pykeepass/fix-tests-with-pyotp-2.12.patch b/pkgs/development/python-modules/pykeepass/fix-tests-with-pyotp-2.12.patch
new file mode 100644
index 000000000000..50d9022e389a
--- /dev/null
+++ b/pkgs/development/python-modules/pykeepass/fix-tests-with-pyotp-2.12.patch
@@ -0,0 +1,28 @@
+From 1a544586770be1d6359505472d32e7826566a55a Mon Sep 17 00:00:00 2001
+From: Noah765 <noah.landgraf@gmx.de>
+Date: Sat, 26 Dec 2026 12:22:37 +0100
+Subject: [PATCH] tests: compare OTP URI instead of parsing it with pyotp
+
+pyotp 2.12 rejects secrets shorter than 80 bits, such as the one in the
+test databases.
+---
+ tests/tests.py | 6 ++++--
+ 1 file changed, 4 insertions(+), 2 deletions(-)
+
+diff --git a/tests/tests.py b/tests/tests.py
+index d36a26ae..53950cd3 100644
+--- a/tests/tests.py
++++ b/tests/tests.py
+@@ -152,8 +152,10 @@ def test_find_entries_by_otp(self):
+         results = self.kp.find_entries(otp='OTPSECRETT', regex=True)
+         self.assertEqual(len(results), 1)
+         self.assertEqual('foobar_entry', results[0].title)
+-        import pyotp
+-        self.assertEqual(len(pyotp.parse_uri(results[0].otp).now()), 6)
++        self.assertEqual(
++            results[0].otp,
++            'otpauth://totp/foobar_entry:foobar?secret=OTPSECRETT&period=30&digits=6&issuer=foobar_entry'
++        )
+ 
+     def test_find_entries(self):
+         results = self.kp.find_entries(title='Root_entry', regex=True)
