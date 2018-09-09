From: =?utf-8?q?Josef_Kemetm=C3=BCller?= <josef.kemetmueller@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages.mapnik: Fix build
Date: Sun, 09 Sep 2018 19:35:34 +0000
Message-ID: <46441.patch.9682933f7597@nixpkgs.nixlore.dev>
In-Reply-To: <46441@nixpkgs.nixlore.dev>
References: <46441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46441/commits/9682933f75979526ff98b5b8c8bfe1a620e9b3a8
X-GitHub-Login: knedlsepp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index cc71d5ec6892..1b949f8ee6d5 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -11120,7 +11120,9 @@ with pkgs;
 
   lzo = callPackage ../development/libraries/lzo { };
 
-  mapnik = callPackage ../development/libraries/mapnik { };
+  mapnik = callPackage ../development/libraries/mapnik {
+    boost = boost.override { enablePython = true; };
+  };
 
   marisa = callPackage ../development/libraries/marisa {};
 
