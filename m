From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] seaweedfs: 4.55 -> 4.58
Date: Sat, 05 Dec 2026 17:18:09 +0000
Message-ID: <598032.patch.624867f7e82b@nixpkgs.nixlore.dev>
In-Reply-To: <598032@nixpkgs.nixlore.dev>
References: <598032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598032/commits/624867f7e82b783a492a57d18850f4fd2e9736da
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/se/seaweedfs-vector/package.nix | 2 +-
 pkgs/by-name/se/seaweedfs-volume/package.nix | 2 +-
 pkgs/by-name/se/seaweedfs-worker/package.nix | 2 +-
 pkgs/by-name/se/seaweedfs/package.nix        | 6 +++---
 4 files changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/se/seaweedfs-vector/package.nix b/pkgs/by-name/se/seaweedfs-vector/package.nix
index 0d78aa648624..2eea6ac67174 100644
--- a/pkgs/by-name/se/seaweedfs-vector/package.nix
+++ b/pkgs/by-name/se/seaweedfs-vector/package.nix
@@ -15,7 +15,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   sourceRoot = "${finalAttrs.src.name}/seaweed-vector";
 
-  cargoHash = "sha256-tskJ74uWGm9lQb0tRxnudrA4qhKR2LpDMnSR16bD9bA=";
+  cargoHash = "sha256-f9xSRLEu5Ct9uA0zKKpaYpQqYnsHCRLX0yrEl/hjWBM=";
 
   env.PROTOC = lib.getExe protobuf;
 
diff --git a/pkgs/by-name/se/seaweedfs-volume/package.nix b/pkgs/by-name/se/seaweedfs-volume/package.nix
index fedc7e1d5ef3..68036f235d99 100644
--- a/pkgs/by-name/se/seaweedfs-volume/package.nix
+++ b/pkgs/by-name/se/seaweedfs-volume/package.nix
@@ -14,7 +14,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   sourceRoot = "${finalAttrs.src.name}/seaweed-volume";
 
-  cargoHash = "sha256-mwuuXOlyI32OVyeWiO49LOrdlEPhVhxhYvOKZL6exDk=";
+  cargoHash = "sha256-CadTGo5wL+AiR0ZIVjBT9bkmQ/0SdVQYJzdzGvQm3O0=";
 
   env.PROTOC = lib.getExe protobuf;
 
diff --git a/pkgs/by-name/se/seaweedfs-worker/package.nix b/pkgs/by-name/se/seaweedfs-worker/package.nix
index 5c2d383730cf..501a64da95f0 100644
--- a/pkgs/by-name/se/seaweedfs-worker/package.nix
+++ b/pkgs/by-name/se/seaweedfs-worker/package.nix
@@ -15,7 +15,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   sourceRoot = "${finalAttrs.src.name}/seaweed-worker";
 
-  cargoHash = "sha256-tVmJYbUYv2ivVWPgGMgwgaOSaY0ZqGZvoJZfMUHker8=";
+  cargoHash = "sha256-GL1gvlQUi1vdTo9xEAX8Dm0/3AjlhKEPVsQqIVs1BPY=";
 
   env.PROTOC = lib.getExe protobuf;
 
diff --git a/pkgs/by-name/se/seaweedfs/package.nix b/pkgs/by-name/se/seaweedfs/package.nix
index d1937e294b00..490d1cd124d6 100644
--- a/pkgs/by-name/se/seaweedfs/package.nix
+++ b/pkgs/by-name/se/seaweedfs/package.nix
@@ -10,7 +10,7 @@
 }:
 buildGoModule (finalAttrs: {
   pname = "seaweedfs";
-  version = "4.55";
+  version = "4.58";
 
   src = fetchFromGitHub {
     owner = "seaweedfs";
@@ -23,10 +23,10 @@ buildGoModule (finalAttrs: {
       find "$out" -name .git -print0 | xargs -0 rm -rf
       popd
     '';
-    hash = "sha256-QCmAIOgyZDS/ABg6A/hqoLiOYPZ88XGSUFD/MGkfr54=";
+    hash = "sha256-VKVZmNEVcQ31tiEe4mSKR63xAla29yCQVze6w2IpyJs=";
   };
 
-  vendorHash = "sha256-CvNs2nekggw840M3/D6nQhNkpPjnOKZ21GK0HsAequI=";
+  vendorHash = "sha256-pUa5DEyiGh02FYhIrrnnjVj/RFnIFw6lLFNihQEgLNQ=";
 
   nativeBuildInputs = [ installShellFiles ];
 
