From: =?utf-8?q?Vladim=C3=ADr_=C4=8Cun=C3=A1t?= <vcunat@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 088/100] poppler: apply a security patch
Date: Tue, 30 Oct 2018 07:25:28 +0000
Message-ID: <49437.patch.f737652f02f0@nixpkgs.nixlore.dev>
In-Reply-To: <49437@nixpkgs.nixlore.dev>
References: <49437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49437/commits/f737652f02f01bc82ab288cd3c9d1f026daa0a81
X-GitHub-Login: Malith97
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As backported in Ubuntu.  On unstable the issue is solved by #45916.
I couldn't find their source repo working with current data,
even that salsa.debian.org, so I copied the patch from their tarball.
---
 .../libraries/poppler/cve-2018-13988.patch    | 19 +++++++++++++++++++
 .../development/libraries/poppler/default.nix |  4 ++++
 2 files changed, 23 insertions(+)
 create mode 100644 pkgs/development/libraries/poppler/cve-2018-13988.patch

diff --git a/pkgs/development/libraries/poppler/cve-2018-13988.patch b/pkgs/development/libraries/poppler/cve-2018-13988.patch
new file mode 100644
index 000000000000..27047a39103d
--- /dev/null
+++ b/pkgs/development/libraries/poppler/cve-2018-13988.patch
@@ -0,0 +1,19 @@
+Taken from https://packages.ubuntu.com/source/xenial/poppler
+diff --git a/poppler/Parser.cc b/poppler/Parser.cc
+index a021994..a1e4d4a 100644
+--- a/poppler/Parser.cc
++++ b/poppler/Parser.cc
+@@ -145,7 +145,12 @@ Object *Parser::getObj(Object *obj, GBool simpleOnly,
+     num = buf1.getInt();
+     shift();
+     if (buf1.isInt() && buf2.isCmd("R")) {
+-      obj->initRef(num, buf1.getInt());
++      const int gen = buf1.getInt();
++
++      if (unlikely(num <= 0 || gen < 0)) {
++          return  new Object();
++      }
++      obj->initRef(num, gen);
+       shift();
+       shift();
+     } else {
diff --git a/pkgs/development/libraries/poppler/default.nix b/pkgs/development/libraries/poppler/default.nix
index 5fcb7d386faf..169949970758 100644
--- a/pkgs/development/libraries/poppler/default.nix
+++ b/pkgs/development/libraries/poppler/default.nix
@@ -21,6 +21,10 @@ stdenv.mkDerivation rec {
     inherit sha256;
   };
 
+  patches = [
+    ./cve-2018-13988.patch
+  ];
+
   outputs = [ "out" "dev" ];
 
   buildInputs = [ libiconv ] ++ libintlOrEmpty ++ lib.optional withData poppler_data;
