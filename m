From: "Marek Mahut" <marek.mahut@satoshilabs.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bubblewrap: CVE-2019-12439
Date: Sun, 16 Jun 2019 10:56:19 +0000
Message-ID: <63198.patch.f7b229006905@nixpkgs.nixlore.dev>
In-Reply-To: <63198@nixpkgs.nixlore.dev>
References: <63198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63198/commits/f7b229006905d742840d0883459c2e6114464a21
X-GitHub-Login: mmahut
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/admin/bubblewrap/default.nix | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/admin/bubblewrap/default.nix b/pkgs/tools/admin/bubblewrap/default.nix
index ba07f75bb36d..45530324e3ff 100644
--- a/pkgs/tools/admin/bubblewrap/default.nix
+++ b/pkgs/tools/admin/bubblewrap/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchurl, libxslt, docbook_xsl, libcap }:
+{ stdenv, fetchurl, libxslt, docbook_xsl, libcap, fetchpatch }:
 
 stdenv.mkDerivation rec {
   name = "bubblewrap-${version}";
@@ -9,6 +9,14 @@ stdenv.mkDerivation rec {
     sha256 = "1y2bdlxnlr84xcbf31lzirc292c5ak9bd2wvcvh4ppsliih6pjny";
   };
 
+  patches = [
+    (fetchpatch {
+      url = "https://github.com/projectatomic/bubblewrap/commit/efc89e3b939b4bde42c10f065f6b7b02958ed50e.patch";
+      name = "CVE-2019-12439.patch";
+      sha256 = "1p2w0ixrr3aca6i26ckmlq8ini4a6kgq53r9f98f7ghvbdlp4dkg";
+    })
+  ];
+
   nativeBuildInputs = [ libcap libxslt docbook_xsl ];
 
   meta = with stdenv.lib; {
