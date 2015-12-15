From: "Robert Helgesson" <robert@rycee.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] colordiff: add archive URL
Date: Tue, 15 Dec 2015 23:52:09 +0000
Message-ID: <11757.patch.d66a1a46e6f1@nixpkgs.nixlore.dev>
In-Reply-To: <11757@nixpkgs.nixlore.dev>
References: <11757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11757/commits/d66a1a46e6f1f82ad8305d669db5c3a8cca147c3
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When a new version of colordiff is released the old tarball is moved to
the archive directory. This breaks builds until the derivation is
updated to the new version. This commit lets fetchurl know about the
archive URL.
---
 pkgs/tools/text/colordiff/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/text/colordiff/default.nix b/pkgs/tools/text/colordiff/default.nix
index 9b041ae4b2be..53e683561fb8 100644
--- a/pkgs/tools/text/colordiff/default.nix
+++ b/pkgs/tools/text/colordiff/default.nix
@@ -4,7 +4,10 @@ stdenv.mkDerivation rec {
   name = "colordiff-1.0.16";
 
   src = fetchurl {
-    url = "http://www.colordiff.org/${name}.tar.gz";
+    urls = [
+      "http://www.colordiff.org/${name}.tar.gz"
+      "http://www.colordiff.org/archive/${name}.tar.gz"
+    ];
     sha256 = "12qkkw13261dra8pg7mzx4r8p9pb0ajb090bib9j1s6hgphwzwga";
   };
 
