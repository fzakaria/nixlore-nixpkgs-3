From: "Boris Sukholitko" <boriss@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] talloc: export archive to allow static linkage
Date: Wed, 26 Nov 2014 18:47:40 +0000
Message-ID: <5142.patch.b1b5712c4342@nixpkgs.nixlore.dev>
In-Reply-To: <5142@nixpkgs.nixlore.dev>
References: <5142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5142/commits/b1b5712c4342e9f771fd96ebc60082269b9f3ee8
X-GitHub-Login: bosu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/talloc/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/libraries/talloc/default.nix b/pkgs/development/libraries/talloc/default.nix
index 2459284b2703..97b633cbff13 100644
--- a/pkgs/development/libraries/talloc/default.nix
+++ b/pkgs/development/libraries/talloc/default.nix
@@ -27,6 +27,10 @@ stdenv.mkDerivation rec {
     "--builtin-libraries=replace"
   ];
 
+  postInstall = ''
+    ar qf $out/lib/libtalloc.a bin/default/talloc_5.o
+  '';
+
   meta = with stdenv.lib; {
     description = "Hierarchical pool based memory allocator with destructors";
     homepage = http://tdb.samba.org/;
