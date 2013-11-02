From: "Eric Kow" <eric.kow@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Avoid --no-cpp-precomp for Perl on darwin
Date: Sat, 02 Nov 2013 09:51:36 +0000
Message-ID: <1160.patch.7e9f59218995@nixpkgs.nixlore.dev>
In-Reply-To: <1160@nixpkgs.nixlore.dev>
References: <1160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1160/commits/7e9f59218995d9acd347781d13baee48477959e3
X-GitHub-Login: kowey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Taken from https://trac.macports.org/ticket/38913
---
 pkgs/development/interpreters/perl/5.16/darwin.patch | 11 +++++++++++
 pkgs/development/interpreters/perl/5.16/default.nix  |  2 +-
 2 files changed, 12 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/development/interpreters/perl/5.16/darwin.patch

diff --git a/pkgs/development/interpreters/perl/5.16/darwin.patch b/pkgs/development/interpreters/perl/5.16/darwin.patch
new file mode 100644
index 000000000000..231853fe51a6
--- /dev/null
+++ b/pkgs/development/interpreters/perl/5.16/darwin.patch
@@ -0,0 +1,11 @@
+--- a/hints/darwin.sh	2013-05-08 11:13:45.000000000 -0600
++++ b/hints/darwin.sh	2013-05-08 11:15:04.000000000 -0600
+@@ -129,7 +129,7 @@
+ 
+ # Avoid Apple's cpp precompiler, better for extensions
+ if [ "X`echo | ${cc} -no-cpp-precomp -E - 2>&1 >/dev/null`" = "X" ]; then
+-    cppflags="${cppflags} -no-cpp-precomp"
++    #cppflags="${cppflags} -no-cpp-precomp"
+ 
+     # This is necessary because perl's build system doesn't
+     # apply cppflags to cc compile lines as it should.
diff --git a/pkgs/development/interpreters/perl/5.16/default.nix b/pkgs/development/interpreters/perl/5.16/default.nix
index 2113faee1640..faddf6a34ba2 100644
--- a/pkgs/development/interpreters/perl/5.16/default.nix
+++ b/pkgs/development/interpreters/perl/5.16/default.nix
@@ -18,7 +18,7 @@ stdenv.mkDerivation rec {
     [ # Do not look in /usr etc. for dependencies.
       ./no-sys-dirs.patch
     ]
-    ++ stdenv.lib.optional stdenv.isDarwin ./no-libutil.patch;
+    ++ stdenv.lib.optional stdenv.isDarwin [ ./darwin.patch ./no-libutil.patch ] ;
 
   # Build a thread-safe Perl with a dynamic libperls.o.  We need the
   # "installstyle" option to ensure that modules are put under
