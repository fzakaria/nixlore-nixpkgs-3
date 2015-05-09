From: "John Ericson" <Ericson2314@Yahoo.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] agda: Remove buildTools, it is unused
Date: Sat, 09 May 2015 03:22:05 +0000
Message-ID: <7769.patch.95c1c686a371@nixpkgs.nixlore.dev>
In-Reply-To: <7769@nixpkgs.nixlore.dev>
References: <7769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7769/commits/95c1c686a371954751003c8108f9b6bd49a5338b
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/agda/default.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/build-support/agda/default.nix b/pkgs/build-support/agda/default.nix
index 03a417a37847..d268bc3b122a 100644
--- a/pkgs/build-support/agda/default.nix
+++ b/pkgs/build-support/agda/default.nix
@@ -37,7 +37,7 @@ in
 
         everythingFile = "Everything.agda";
 
-        propagatedBuildInputs = self.buildDepends ++ self.buildTools;
+        propagatedBuildInputs = self.buildDepends;
         propagatedUserEnvPkgs = self.buildDepends;
 
         # Immediate source directories under which modules can be found.
@@ -50,8 +50,6 @@ in
         # would make a direct copy of the whole thing.
         topSourceDirectories = [ "src" ];
 
-        buildTools = [];
-
         # Extra stuff to pass to the Agda binary.
         extraBuildFlags = [ "-i ." ];
         buildFlags = let r = map (x: "-i " + x + "/share/agda") self.buildDepends;
