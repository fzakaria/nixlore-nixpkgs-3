From: "taku0" <mxxouy6x3m_github@tatapa.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rpm: fix build error with chroot
Date: Wed, 04 May 2016 09:49:44 +0000
Message-ID: <15212.patch.ae890892da6a@nixpkgs.nixlore.dev>
In-Reply-To: <15212@nixpkgs.nixlore.dev>
References: <15212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15212/commits/ae890892da6acd0b56301423426692eb34d56edc
X-GitHub-Login: taku0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/package-management/rpm/default.nix         |  2 ++
 .../package-management/rpm/no_mkdir_in_chroot.patch   | 11 +++++++++++
 2 files changed, 13 insertions(+)
 create mode 100644 pkgs/tools/package-management/rpm/no_mkdir_in_chroot.patch

diff --git a/pkgs/tools/package-management/rpm/default.nix b/pkgs/tools/package-management/rpm/default.nix
index 6c2c9a350adc..15dafbe2b723 100644
--- a/pkgs/tools/package-management/rpm/default.nix
+++ b/pkgs/tools/package-management/rpm/default.nix
@@ -19,6 +19,8 @@ stdenv.mkDerivation rec {
 
   NIX_CFLAGS_LINK = "-L${elfutils}/lib";
 
+  patches = [ ./no_mkdir_in_chroot.patch ];
+
   postPatch = ''
     # For Python3, the original expression evaluates as 'python3.4' but we want 'python3.4m' here
     substituteInPlace configure --replace 'python''${PYTHON_VERSION}' ${python.executable}
diff --git a/pkgs/tools/package-management/rpm/no_mkdir_in_chroot.patch b/pkgs/tools/package-management/rpm/no_mkdir_in_chroot.patch
new file mode 100644
index 000000000000..a55f15cdce01
--- /dev/null
+++ b/pkgs/tools/package-management/rpm/no_mkdir_in_chroot.patch
@@ -0,0 +1,11 @@
+diff -u a/Makefile.in b/Makefile.in
+--- a/Makefile.in	2016-05-04 17:46:52.453406808 +0900
++++ b/Makefile.in	2016-05-04 17:49:25.406651217 +0900
+@@ -1809,7 +1809,6 @@
+ 		$(SHELL) $(top_srcdir)/installplatform \
+ 			rpmrc platform macros \
+ 			$(RPMCANONVENDOR) $(RPMCANONOS) $(RPMCANONGNU)
+-	@$(MKDIR_P) $(DESTDIR)$(localstatedir)/tmp
+ 
+ # XXX to appease distcheck we need to remove "stuff" here...
+ uninstall-local:
