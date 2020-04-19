From: "Patrick Hilhorst" <git@hilhorst.be>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] ascii2binary: init @ 2.14
Date: Sun, 19 Apr 2020 09:07:37 +0000
Message-ID: <85540.patch.c014c8ea654c@nixpkgs.nixlore.dev>
In-Reply-To: <85540@nixpkgs.nixlore.dev>
References: <85540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85540/commits/c014c8ea654c23e81520c1f2e2ce41a3226d4254
X-GitHub-Login: Synthetica9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/text/ascii2binary/default.nix | 20 ++++++++++++++++++++
 pkgs/top-level/all-packages.nix          |  2 ++
 2 files changed, 22 insertions(+)
 create mode 100644 pkgs/tools/text/ascii2binary/default.nix

diff --git a/pkgs/tools/text/ascii2binary/default.nix b/pkgs/tools/text/ascii2binary/default.nix
new file mode 100644
index 000000000000..01c23720622c
--- /dev/null
+++ b/pkgs/tools/text/ascii2binary/default.nix
@@ -0,0 +1,20 @@
+{ stdenv, fetchurl }:
+
+stdenv.mkDerivation rec {
+  pname = "ascii2binary";
+  version = "2.14";
+
+  src = fetchurl {
+    # The "normal" url gives a 404.
+    # url = "https://billposer.org/Software/Downloads/${pname}-${version}.tar.bz2";
+    # Use Debian's mirror instead:
+    url = "mirror://debian/pool/main/a/${pname}/${pname}_${version}.orig.tar.gz";
+    sha256 = "1a9md30a60mrr6jri172m88ni5ygj1i8ghdzfgjksl6w5cmk7p5d";
+  };
+
+  meta = with stdenv.lib; {
+    description = "Convert between ASCII, hexadecimal and binary representations";
+    homepage = "https://www.billposer.org/software.html";
+    maintainers = with maintainers; [ synthetica ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ad4bb9f8a97e..f7b23a56233f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -703,6 +703,8 @@ in
 
   ascii = callPackage ../tools/text/ascii { };
 
+  ascii2binary = callPackage ../tools/text/ascii2binary { };
+
   asciinema = callPackage ../tools/misc/asciinema {};
 
   asciiquarium = callPackage ../applications/misc/asciiquarium {};
