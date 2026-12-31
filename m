From: "euxane" <euxane.trangirard@euxane.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wget: add upstream fix for CVE-2026-58472 patch regression
Date: Thu, 31 Dec 2026 20:42:18 +0000
Message-ID: <609947.patch.740964591ebb@nixpkgs.nixlore.dev>
In-Reply-To: <609947@nixpkgs.nixlore.dev>
References: <609947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609947/commits/740964591ebbddbdd2b41e1bd03b0796d4ffb263
X-GitHub-Login: pacien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream patch dd692d9 for CVE-2026-58472 introduced a buffer overflow
(added in nixpkgs PR #539576).

This adds the follow-up patch to fix this regression.
---
 pkgs/by-name/wg/wget/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/wg/wget/package.nix b/pkgs/by-name/wg/wget/package.nix
index c5435366569a..cb7da201fb20 100644
--- a/pkgs/by-name/wg/wget/package.nix
+++ b/pkgs/by-name/wg/wget/package.nix
@@ -54,6 +54,11 @@ stdenv.mkDerivation (finalAttrs: {
       url = "https://gitlab.com/gnuwget/wget/-/commit/dd692d9cea5335b181d877ae917fe6e75587a812.patch";
       hash = "sha256-FAlglKTZili9Y4ivSRLOEaOgektFmq4u6yyH+8WzQao=";
     })
+    (fetchpatch {
+      name = "fix-cve-2026-58472-regression";
+      url = "https://gitlab.com/gnuwget/wget/-/commit/f76978a51ba9365e7ecaed96c1cfb73197a38ca2.patch";
+      hash = "sha256-AXXMVjXZBhm0zvWBnvmqagW6KynrdKJMWxMCoZGFbl0=";
+    })
   ];
 
   preConfigure = ''
