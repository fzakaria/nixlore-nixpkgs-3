From: "Toni Reina" <areina0@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] aspell-dict-ca: init at 2.1.5-1
Date: Wed, 15 Feb 2017 11:42:03 +0000
Message-ID: <22825.patch.4e72d2da504a@nixpkgs.nixlore.dev>
In-Reply-To: <22825@nixpkgs.nixlore.dev>
References: <22825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22825/commits/4e72d2da504a0e6b957df7d15ca280e6f314ac8b
X-GitHub-Login: areina
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/aspell/dictionaries.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/development/libraries/aspell/dictionaries.nix b/pkgs/development/libraries/aspell/dictionaries.nix
index be61640553d3..fc6b47e8a63c 100644
--- a/pkgs/development/libraries/aspell/dictionaries.nix
+++ b/pkgs/development/libraries/aspell/dictionaries.nix
@@ -28,6 +28,15 @@ let
 
 in {
 
+  ca = buildDict {
+    shortName = "ca-2.1.5-1";
+    fullName = "Catalan";
+    src = fetchurl {
+      url = mirror://gnu/aspell/dict/ca/aspell6-ca-2.1.5-1.tar.bz2;
+      sha256 = "1fb5y5kgvk25nlsfvc8cai978hg66x3pbp9py56pldc7vxzf9npb";
+    };
+  };
+
   cs = buildDict {
     shortName = "cs-20040614-1";
     fullName = "Czech";
