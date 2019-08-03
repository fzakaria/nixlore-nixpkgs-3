From: "Izorkin" <izorkin@elven.pw>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/9] phpPackages.pthreads: init at 3.2.0-dev
Date: Sat, 03 Aug 2019 14:32:00 +0000
Message-ID: <65846.patch.39da057b4c55@nixpkgs.nixlore.dev>
In-Reply-To: <65846@nixpkgs.nixlore.dev>
References: <65846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65846/commits/39da057b4c55a6dad3dae0e38352ee8ae501e9f0
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/php-packages.nix | 18 +++++++++++++++++-
 1 file changed, 17 insertions(+), 1 deletion(-)

diff --git a/pkgs/top-level/php-packages.nix b/pkgs/top-level/php-packages.nix
index 2d23c51398aa..79a17acd46a5 100644
--- a/pkgs/top-level/php-packages.nix
+++ b/pkgs/top-level/php-packages.nix
@@ -493,7 +493,9 @@ let
     };
   };
 
-  pthreads = assert (pkgs.config.php.zts or false); assert !isPhp73; buildPecl rec {
+  pthreads = if isPhp73 then pthreads32-dev else pthreads32;
+
+  pthreads32 = assert (pkgs.config.php.zts or false); assert !isPhp73; buildPecl rec {
     version = "3.2.0";
     pname = "pthreads";
 
@@ -507,6 +509,20 @@ let
     buildInputs = with pkgs; [ pcre.dev ];
   };
 
+  pthreads32-dev = assert (pkgs.config.php.zts or false); assert isPhp73; buildPecl rec {
+    version = "3.2.0-dev";
+    pname = "pthreads";
+
+    src = pkgs.fetchFromGitHub {
+      owner = "krakjoe";
+      repo = "pthreads";
+      rev = "4d1c2483ceb459ea4284db4eb06646d5715e7154";
+      sha256 = "07kdxypy0bgggrfav2h1ccbv67lllbvpa3s3zsaqci0gq4fyi830";
+    };
+
+    buildInputs = with pkgs; [ pcre2.dev ];
+  };
+
   redis = buildPecl rec {
     version = "4.3.0";
     pname = "redis";
