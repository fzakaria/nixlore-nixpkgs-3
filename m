From: "Charles Strahan" <charles.c.strahan@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] libetpan: bump version up to 1.6
Date: Mon, 22 Dec 2014 04:59:37 +0000
Message-ID: <5430.patch.7aea792521ba@nixpkgs.nixlore.dev>
In-Reply-To: <5430@nixpkgs.nixlore.dev>
References: <5430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5430/commits/7aea792521ba36d3fb882280418e67d34b83e6a9
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/libraries/libetpan/default.nix | 18 +++++++++---------
 1 file changed, 9 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/libraries/libetpan/default.nix b/pkgs/development/libraries/libetpan/default.nix
index e628490f159a..aa201106e3cf 100644
--- a/pkgs/development/libraries/libetpan/default.nix
+++ b/pkgs/development/libraries/libetpan/default.nix
@@ -1,24 +1,24 @@
 { autoconf, automake, fetchgit, libtool, stdenv, openssl }:
 
-let version = "1.5"; in
+let version = "1.6"; in
 
 stdenv.mkDerivation {
   name = "libetpan-${version}";
 
-  meta = with stdenv.lib; {
-    description = "An efficient, portable library for different kinds of mail access: IMAP, SMTP, POP, and NNTP";
-    homepage = http://www.etpan.org/libetpan.html;
-    license = licenses.bsd3;
-    platforms = platforms.linux;
-  };
-
   src = fetchgit {
     url = "git://github.com/dinhviethoa/libetpan";
     rev = "refs/tags/" + version;
-    sha256 = "bf9465121a0fb09418215ee3474a400ea5bc5ed05a6811a2978afe4905e140c9";
+    sha256 = "12n0vd0bwdyjcmwmpv1hdq5l04mqy6qfyy8mhsblddqaa1ah9qy8";
   };
 
   buildInputs = [ autoconf automake libtool openssl ];
 
   configureScript = "./autogen.sh";
+
+  meta = with stdenv.lib; {
+    description = "An efficient, portable library for different kinds of mail access: IMAP, SMTP, POP, and NNTP";
+    homepage = http://www.etpan.org/libetpan.html;
+    license = licenses.bsd3;
+    platforms = platforms.linux;
+  };
 }
