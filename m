From: "kiloreux" <kiloreux@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/8] Added libopencore support
Date: Tue, 08 Aug 2017 07:09:16 +0000
Message-ID: <28034.patch.ea4d01b8574c@nixpkgs.nixlore.dev>
In-Reply-To: <28034@nixpkgs.nixlore.dev>
References: <28034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28034/commits/ea4d01b8574c125c6ac98fb4d241c95c7e8a6495
X-GitHub-Login: kiloreux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libopencore/default.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)
 create mode 100644 pkgs/development/libraries/libopencore/default.nix

diff --git a/pkgs/development/libraries/libopencore/default.nix b/pkgs/development/libraries/libopencore/default.nix
new file mode 100644
index 000000000000..1d64c36a1449
--- /dev/null
+++ b/pkgs/development/libraries/libopencore/default.nix
@@ -0,0 +1,10 @@
+{stdenv, fetchurl}:
+
+stdenv.mkDerivation {
+  name = "opencore-amr";
+  src = fetchurl {
+    url = https://vorboss.dl.sourceforge.net/project/opencore-amr/opencore-amr/opencore-amr-0.1.5.tar.gz;
+    sha256 = "0hfk9khz3by0119h3jdwgdfd7jgkdbzxnmh1wssvylgnsnwnq01c";
+  };
+
+}
