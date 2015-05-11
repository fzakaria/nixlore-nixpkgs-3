From: "Shea Levy" <shea@shealevy.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 9/9] perl: Fix Errno.pm on gcc 5.
Date: Mon, 11 May 2015 11:43:06 +0000
Message-ID: <7807.patch.42fa0c739aac@nixpkgs.nixlore.dev>
In-Reply-To: <7807@nixpkgs.nixlore.dev>
References: <7807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7807/commits/42fa0c739aac242740828f7055a30eba55574036
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See https://rt.perl.org/Ticket/Display.html?id=125223
---
 pkgs/development/interpreters/perl/5.20/default.nix |  2 ++
 pkgs/development/interpreters/perl/5.20/gcc-5.patch | 12 ++++++++++++
 2 files changed, 14 insertions(+)
 create mode 100644 pkgs/development/interpreters/perl/5.20/gcc-5.patch

diff --git a/pkgs/development/interpreters/perl/5.20/default.nix b/pkgs/development/interpreters/perl/5.20/default.nix
index 0ad955d03630..27fa5c2f48dd 100644
--- a/pkgs/development/interpreters/perl/5.20/default.nix
+++ b/pkgs/development/interpreters/perl/5.20/default.nix
@@ -32,6 +32,8 @@ stdenv.mkDerivation rec {
     [ # Do not look in /usr etc. for dependencies.
       ./no-sys-dirs.patch
     ]
+    # https://rt.perl.org/Ticket/Display.html?id=125223
+    ++ optional (stdenv.cc.cc.isGNU or false) ./gcc-5.patch
     ++ optional stdenv.isSunOS ./ld-shared.patch
     ++ stdenv.lib.optional stdenv.isDarwin [ ./cpp-precomp.patch ./no-libutil.patch ] ;
 
diff --git a/pkgs/development/interpreters/perl/5.20/gcc-5.patch b/pkgs/development/interpreters/perl/5.20/gcc-5.patch
new file mode 100644
index 000000000000..8afd290ad692
--- /dev/null
+++ b/pkgs/development/interpreters/perl/5.20/gcc-5.patch
@@ -0,0 +1,12 @@
+diff -Naur perl-5.20.2-orig/ext/Errno/Errno_pm.PL perl-5.20.2/ext/Errno/Errno_pm.PL
+--- perl-5.20.2-orig/ext/Errno/Errno_pm.PL	2015-01-31 14:48:53.000000000 -0500
++++ perl-5.20.2/ext/Errno/Errno_pm.PL	2015-05-20 07:39:49.255478199 -0400
+@@ -239,7 +239,7 @@
+ 		or die "Cannot exec $cpp";
+         } else {
+ 	    my $cpp = default_cpp();
+-	    open(CPPO,"$cpp < errno.c |")
++	    open(CPPO,"$cpp -P < errno.c |")
+ 		or die "Cannot exec $cpp";
+ 	}
+ 
