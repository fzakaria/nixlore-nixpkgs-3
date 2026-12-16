From: "Nikita Pedorich" <pedorich.n@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] playit: 2.1.0 -> 2.1.1
Date: Wed, 16 Dec 2026 15:37:36 +0000
Message-ID: <603238.patch.ebf7540fa83d@nixpkgs.nixlore.dev>
In-Reply-To: <603238@nixpkgs.nixlore.dev>
References: <603238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603238/commits/ebf7540fa83d78ecb87f57f444a3227a298db808
X-GitHub-Login: pedorich-n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pl/playit/package.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/pl/playit/package.nix b/pkgs/by-name/pl/playit/package.nix
index 63cf58e66b96..32de038aba70 100644
--- a/pkgs/by-name/pl/playit/package.nix
+++ b/pkgs/by-name/pl/playit/package.nix
@@ -15,16 +15,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "playit";
-  version = "2.1.0";
+  version = "2.1.1";
 
   src = fetchFromGitHub {
     owner = "playit-cloud";
     repo = "playit-agent";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-6MOeXcgpbu72e9Banx/uPAXame9Vv4UA5S19Nq0Zaj8=";
+    hash = "sha256-IJBhkfHnlexNTPwFeEhan989B4Ft34QLvxiAGyvEf54=";
   };
 
-  cargoHash = "sha256-OYRF9ManXidmV3qntz0I3zTHb3W2obwLSydZ5MlytEU=";
+  cargoHash = "sha256-NP0nsTq2QBV0wuPSrLdnTNyzo+mdJGdIPq1cFPMsENY=";
 
   cargoBuildFlags = [
     "--workspace"
@@ -83,7 +83,9 @@ rustPlatform.buildRustPackage (finalAttrs: {
   '';
 
   passthru = {
-    updateScript = nix-update-script { };
+    updateScript = nix-update-script {
+      extraArgs = [ "--version-regex=^v(\\d+\\.\\d+\\.\\d+)$" ];
+    };
 
     tests = {
       inherit (nixosTests) playit;
