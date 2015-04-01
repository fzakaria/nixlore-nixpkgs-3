From: =?utf-8?q?Mads_Lindstr=C3=B8m?= <mads.lindstroem@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Adding Danish dictionary to Aspell
Date: Wed, 01 Apr 2015 12:57:22 +0000
Message-ID: <7121.patch.9ea1b6351352@nixpkgs.nixlore.dev>
In-Reply-To: <7121@nixpkgs.nixlore.dev>
References: <7121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7121/commits/9ea1b63513526f932c5fea52e10c2db8985e6a0b
X-GitHub-Login: Lindstroem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/aspell/dictionaries.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/development/libraries/aspell/dictionaries.nix b/pkgs/development/libraries/aspell/dictionaries.nix
index cc0f51eb68d5..3fb49c2be248 100644
--- a/pkgs/development/libraries/aspell/dictionaries.nix
+++ b/pkgs/development/libraries/aspell/dictionaries.nix
@@ -37,6 +37,15 @@ in {
     };
   };
 
+  da = buildDict {
+    shortName = "da-1.4.42-1";
+    fullName = "Danish";
+    src = fetchurl {
+      url = mirror://gnu/aspell/dict/da/aspell5-da-1.4.42-1.tar.bz2;
+      sha256 = "1hfkmiyhgrx5lgrb2mffjbdn1hivrm73wcg7x0iid74p2yb0fjpp";
+    };
+  };
+
   de = buildDict {
     shortName = "de-20030222-1";
     fullName = "German";
