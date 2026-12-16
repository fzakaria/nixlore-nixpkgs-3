From: "eljamm" <fedi.jamoussi@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pixelfed: fix CVE-2026-144668
Date: Wed, 16 Dec 2026 14:16:33 +0000
Message-ID: <603212.patch.379366391bed@nixpkgs.nixlore.dev>
In-Reply-To: <603212@nixpkgs.nixlore.dev>
References: <603212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603212/commits/379366391bed5504073313c13fa7c4f73d9e2a56
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See: https://github.com/NixOS/nixpkgs/issues/599352

Co-authored-by: Thomas Gerbet <thomas@gerbet.me>
(cherry picked from commit e4814321f4aaf78674e13ea8945610f0f7b4dbe8)
---
 pkgs/by-name/pi/pixelfed/package.nix | 15 +++++++++++++++
 1 file changed, 15 insertions(+)

diff --git a/pkgs/by-name/pi/pixelfed/package.nix b/pkgs/by-name/pi/pixelfed/package.nix
index 14de4d72b8c0..e24ea97e0b4c 100644
--- a/pkgs/by-name/pi/pixelfed/package.nix
+++ b/pkgs/by-name/pi/pixelfed/package.nix
@@ -1,6 +1,7 @@
 {
   lib,
   fetchFromGitHub,
+  fetchpatch2,
   php,
   nixosTests,
   nix-update-script,
@@ -39,6 +40,20 @@ phpPackage.buildComposerProject2 (finalAttrs: {
     hash = "sha256-50SjsCPCNmErBfAe0dYl0bpaWoJ3v2qikABcpCgEkmQ=";
   };
 
+  patches = [
+    # https://github.com/NixOS/nixpkgs/issues/599352
+    (fetchpatch2 {
+      name = "CVE-2026-144668_matches-actor-url-concern.patch";
+      url = "https://github.com/pixelfed/pixelfed/commit/d9d2a9d2e6891f6c1269da9c9c4051676e4c7098.patch?full_index=1";
+      hash = "sha256-5Ob6CcDD4f8lcaCoGj7WU9ZfW2DInDCXqu9xM99RvJM=";
+    })
+    (fetchpatch2 {
+      name = "CVE-2026-144668_update-deleteWorker-job.patch";
+      url = "https://github.com/pixelfed/pixelfed/commit/a782bba6363838a04883de8685499576ad8ba3ce.patch?full_index=1";
+      hash = "sha256-44gzxWCdGYA9ndfqpZBDzbpz7dJnwzrAduK0vO5SAw4=";
+    })
+  ];
+
   vendorHash = "sha256-QCfbArftb6+SZXsvaDET/IyyyaSV+HosU9ckBrnnm3s=";
 
   postInstall = ''
