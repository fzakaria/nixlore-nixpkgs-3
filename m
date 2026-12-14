From: =?utf-8?q?Michal_Koutensk=C3=BD?= <michal@koutensky.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gonic: patch CVE-2026-142316
Date: Mon, 14 Dec 2026 06:40:47 +0000
Message-ID: <602218.patch.c3a4d3b1a1d1@nixpkgs.nixlore.dev>
In-Reply-To: <602218@nixpkgs.nixlore.dev>
References: <602218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602218/commits/c3a4d3b1a1d1a68c71c9115873e78e560fdb80cc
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
index 292ea2a17133..f44eede34c60 100644
--- a/pkgs/by-name/go/gonic/package.nix
+++ b/pkgs/by-name/go/gonic/package.nix
@@ -15,6 +15,7 @@
   # but avoids the dependency on mpv at least.
   jukeboxSupport ? true,
   mpv,
+  fetchpatch2,
 }:
 
 buildGo127Module (finalAttrs: {
@@ -29,6 +30,14 @@ buildGo127Module (finalAttrs: {
 
   vendorHash = "sha256-W/9BD/s+OUteXPIFm3ZJ+Eh+W6VfS8stgx98MLLk2ys=";
 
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
