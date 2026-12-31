From: "Santhosh Raju" <santhosh.raju@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/13] zitadel: 4.22.0 -> 4.23.2
Date: Thu, 31 Dec 2026 20:53:43 +0000
Message-ID: <609953.patch.ef05632b5d88@nixpkgs.nixlore.dev>
In-Reply-To: <609953@nixpkgs.nixlore.dev>
References: <609953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609953/commits/ef05632b5d888b2d8a98e32dd456a6655259ccef
X-GitHub-Login: fraggerfox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261231205343.6XqA9pkL-nxnDVKxa1uxavKxiHp_sl_uKqzvTDOyEic@z>

https://github.com/zitadel/zitadel/releases/tag/v4.23.2
https://github.com/zitadel/zitadel/compare/v4.22.0...v4.23.2

Assisted-by: Claude Code (Claude Fable 5.2)
---
 pkgs/by-name/zi/zitadel/console.nix | 6 +++---
 pkgs/by-name/zi/zitadel/package.nix | 8 ++++----
 2 files changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/zi/zitadel/console.nix b/pkgs/by-name/zi/zitadel/console.nix
index 083bb7642880..8e21800eec4c 100644
--- a/pkgs/by-name/zi/zitadel/console.nix
+++ b/pkgs/by-name/zi/zitadel/console.nix
@@ -32,7 +32,7 @@ let
     workDir = "console";
     bufArgs = "../proto --include-imports --include-wkt";
     outputPath = "src/app/proto";
-    hash = "sha256-rKUvvJU/edaAtlTGYD11YXZ+//0f6BEeyUHNbZ8aZFI=";
+    hash = "sha256-7HMsziBYUisNI916qJkdk7W5QZKJoZusRQUffsYKB9g=";
   };
 
   # Generated code for the @zitadel/proto workspace package, used by the
@@ -47,7 +47,7 @@ let
       mkdir $out
       cp -r cjs es types $out
     '';
-    hash = "sha256-wqi93eg0rG01kvKV84XeZ7og+L74NTHpLsw7bw47LwY=";
+    hash = "sha256-EsPCJUPti1tPFGvmN7v65JgjykanzGxscfTL34uuUIw=";
   };
 in
 stdenv.mkDerivation (finalAttrs: {
@@ -67,7 +67,7 @@ stdenv.mkDerivation (finalAttrs: {
       ;
     inherit pnpm;
     fetcherVersion = 3;
-    hash = "sha256-HD7xb5P1Kii79SCLsGBYuJVV1zG9AEBuVML4ytvWt4k=";
+    hash = "sha256-7ATLbJhBXe2BWlM60ZlwA3/1RQelPOQXBcZ0B0tC8rA=";
   };
 
   nativeBuildInputs = [
diff --git a/pkgs/by-name/zi/zitadel/package.nix b/pkgs/by-name/zi/zitadel/package.nix
index ac4c7107b00a..9006d4c43ea3 100644
--- a/pkgs/by-name/zi/zitadel/package.nix
+++ b/pkgs/by-name/zi/zitadel/package.nix
@@ -18,14 +18,14 @@
 }:
 
 let
-  version = "4.22.0";
+  version = "4.23.2";
   zitadelRepo = fetchFromGitHub {
     owner = "zitadel";
     repo = "zitadel";
     tag = "v${version}";
-    hash = "sha256-NaXwu+s+X1WpIKbQAtbizyA1rMEpJ2BPJs2KGn5kvo4=";
+    hash = "sha256-y849N/3wStjEOoKs2owdJInxfnf5fYjcsS7fQgyGiSA=";
   };
-  goModulesHash = "sha256-I06cv6p8YkEiYEAVUS+Ad6LBL7YQNiHsbg3DwDNY5vY=";
+  goModulesHash = "sha256-53fKw49mEvJCXTUDsbu3qKvmzTARRKWwJVdz0Ca0nh8=";
 
   buildZitadelProtocGen =
     name:
@@ -103,7 +103,7 @@ let
       protoc-gen-zitadel
     ];
     outputPath = ".artifacts";
-    hash = "sha256-zmPiMOg+WXzIC1gmaeFZjOSk+hLgNiLrNPF5GxNCZGw=";
+    hash = "sha256-3/zXszpjZnrAT3A7fhsipg+NsjEsA9lwhMXVYt8ibvc=";
   };
 in
 buildGoModule rec {
