From: =?utf-8?q?Michal_Koutensk=C3=BD?= <michal@koutensky.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gonic: patch CVE-2026-142316
Date: Mon, 14 Dec 2026 06:40:37 +0000
Message-ID: <602217.patch.be9112810a19@nixpkgs.nixlore.dev>
In-Reply-To: <602217@nixpkgs.nixlore.dev>
References: <602217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602217/commits/be9112810a1956d813528f2e4c8f6aae2186a990
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://tracker.security.nixos.org/suggestions/by-id/83784

(cherry picked from commit 912cdf3666940d29ee9dc26161f25c476161d057)
---
 pkgs/by-name/go/gonic/package.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/by-name/go/gonic/package.nix b/pkgs/by-name/go/gonic/package.nix
index c61278a5fa2c..ce8dca0f76d5 100644
--- a/pkgs/by-name/go/gonic/package.nix
+++ b/pkgs/by-name/go/gonic/package.nix
@@ -16,6 +16,7 @@
   transcodingSupport ? true,
   ffmpeg,
   mpv,
+  fetchpatch2,
 }:
 
 buildGoModule (finalAttrs: {
@@ -30,6 +31,14 @@ buildGoModule (finalAttrs: {
 
   vendorHash = "sha256-OynYgtqWNMyrUvysi9cNqL0nAfUXP8cOEx02lSP6E7E=";
 
+  patches = [
+    (fetchpatch2 {
+      name = "cve-2026-142316.patch";
+      url = "https://github.com/sentriz/gonic/commit/3294de97e583ce3254120a68911684a095322911.patch?full_index=1";
+      hash = "sha256-+l0VBLpSqXKAJAmVIuA2UzdHeTSyamk4EjUXpxRD84o=";
+    })
+  ];
+
   # TODO(Profpatsch): write a test for transcoding support,
   # since it is prone to break
   postPatch =
