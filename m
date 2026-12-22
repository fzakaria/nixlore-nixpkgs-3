From: "Connor Grady" <connor.grady@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/18] qui: replace subPackages with excludedPackages
Date: Tue, 22 Dec 2026 17:26:18 +0000
Message-ID: <606041.patch.aa259a0a823d@nixpkgs.nixlore.dev>
In-Reply-To: <606041@nixpkgs.nixlore.dev>
References: <606041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606041/commits/aa259a0a823dec70852a10e966ebe45140238761
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: OpenCode (Claude Opus 5.5)
(cherry picked from commit 51d196e5218249cdb26bbe7dd5aad2fc535b593d)
---
 pkgs/by-name/qu/qui/package.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/qu/qui/package.nix b/pkgs/by-name/qu/qui/package.nix
index e10c759a0426..1aba04d8217c 100644
--- a/pkgs/by-name/qu/qui/package.nix
+++ b/pkgs/by-name/qu/qui/package.nix
@@ -61,7 +61,12 @@ buildGo127Module (finalAttrs: {
     cp -r ${finalAttrs.qui-web}/* web/dist
   '';
 
-  subPackages = [ "cmd/qui" ];
+  excludedPackages = [
+    "internal/automationsgen"
+    "internal/testutil/fakebrrbin/serve"
+    "internal/testutil/postgres"
+    "scripts"
+  ];
 
   ldflags = [
     "-X github.com/autobrr/qui/internal/buildinfo.Version=${finalAttrs.version}"
