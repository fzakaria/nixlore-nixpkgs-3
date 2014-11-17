From: "Nikolay Amiantov" <ab@fmap.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openssh: add version with no private key access rights check
Date: Mon, 17 Nov 2014 15:56:36 +0000
Message-ID: <5015.patch.d4bdf7683f52@nixpkgs.nixlore.dev>
In-Reply-To: <5015@nixpkgs.nixlore.dev>
References: <5015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5015/commits/d4bdf7683f5243d394972df158a0d99a4ccb1d06
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/openssh/default.nix     |  3 +-
 .../openssh/private-key-rights.patch          | 28 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  5 +++-
 3 files changed, 34 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/tools/networking/openssh/private-key-rights.patch

diff --git a/pkgs/tools/networking/openssh/default.nix b/pkgs/tools/networking/openssh/default.nix
index 453b6d8623f3..c06c104dacd3 100644
--- a/pkgs/tools/networking/openssh/default.nix
+++ b/pkgs/tools/networking/openssh/default.nix
@@ -2,6 +2,7 @@
 , etcDir ? null
 , hpnSupport ? false
 , withKerberos ? false
+, noKeyRightsCheck ? false
 , kerberos
 }:
 
@@ -41,7 +42,7 @@ stdenv.mkDerivation rec {
         + "hpb=9cbb60f5e4932634db04c330c88abc49cc5567bd";
       sha256 = "160c434igl2r8q4cavhdlwvnbqizx444sjrhg98f997pyhz524h9";
     })
-  ];
+  ] ++ stdenv.lib.optional noKeyRightsCheck ./private-key-rights.patch;
 
   buildInputs = [ zlib openssl libedit pkgconfig pam ]
     ++ stdenv.lib.optional withKerberos [ kerberos ];
diff --git a/pkgs/tools/networking/openssh/private-key-rights.patch b/pkgs/tools/networking/openssh/private-key-rights.patch
new file mode 100644
index 000000000000..0dde3316ea57
--- /dev/null
+++ b/pkgs/tools/networking/openssh/private-key-rights.patch
@@ -0,0 +1,28 @@
+diff -ru3 openssh-6.6p1-old/authfile.c openssh-6.6p1/authfile.c
+--- openssh-6.6p1-old/authfile.c	2014-02-04 04:20:15.000000000 +0400
++++ openssh-6.6p1/authfile.c	2014-11-17 18:23:47.486062501 +0300
+@@ -971,24 +971,6 @@
+ 
+ 	if (fstat(fd, &st) < 0)
+ 		return 0;
+-	/*
+-	 * if a key owned by the user is accessed, then we check the
+-	 * permissions of the file. if the key owned by a different user,
+-	 * then we don't care.
+-	 */
+-#ifdef HAVE_CYGWIN
+-	if (check_ntsec(filename))
+-#endif
+-	if ((st.st_uid == getuid()) && (st.st_mode & 077) != 0) {
+-		error("@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@");
+-		error("@         WARNING: UNPROTECTED PRIVATE KEY FILE!          @");
+-		error("@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@");
+-		error("Permissions 0%3.3o for '%s' are too open.",
+-		    (u_int)st.st_mode & 0777, filename);
+-		error("It is required that your private key files are NOT accessible by others.");
+-		error("This private key will be ignored.");
+-		return 0;
+-	}
+ 	return 1;
+ }
+ 
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index fd5037db13a2..abe3a2ac1555 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -313,7 +313,8 @@ let
   };
 
   fetchgitPrivate = import ../build-support/fetchgit/private.nix {
-    inherit fetchgit writeScript openssh stdenv;
+    inherit fetchgit writeScript stdenv;
+    openssh = openssh_no_key_check;
   };
 
   fetchgitrevision = import ../build-support/fetchgitrevision runCommand git;
@@ -1960,6 +1961,8 @@ let
       pam = if stdenv.isLinux then pam else null;
     };
 
+  openssh_no_key_check = pkgs.appendToName "no-key-check" (openssh.override { noKeyRightsCheck = true; });
+
   openssh_hpn = pkgs.appendToName "with-hpn" (openssh.override { hpnSupport = true; });
 
   openssh_with_kerberos = pkgs.appendToName "with-kerberos" (openssh.override { withKerberos = true; });
