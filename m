From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/14] epm: enable strictDeps and structuredAttrs
Date: Mon, 21 Dec 2026 12:21:07 +0000
Message-ID: <605490.patch.9b6076ea31ca@nixpkgs.nixlore.dev>
In-Reply-To: <605490@nixpkgs.nixlore.dev>
References: <605490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605490/commits/9b6076ea31ca5f215b257adf762e05e531a8ca34
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: T3 Code (Claude Opus 5.5)
---
 pkgs/by-name/ep/epm/package.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/by-name/ep/epm/package.nix b/pkgs/by-name/ep/epm/package.nix
index 35d36a1e7737..f1a0dd41afb8 100644
--- a/pkgs/by-name/ep/epm/package.nix
+++ b/pkgs/by-name/ep/epm/package.nix
@@ -30,8 +30,17 @@ stdenv.mkDerivation (finalAttrs: {
     })
   ];
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   buildInputs = [ rpm ];
 
+  # Programs that epm runs, otherwise searched in PATH
+  configureFlags = [
+    "ac_cv_path_RPM=${lib.getExe' rpm "rpm"}"
+    "ac_cv_path_RPMBUILD=${lib.getExe' rpm "rpmbuild"}"
+  ];
+
   meta = {
     description = "ESP Package Manager generates distribution archives for a variety of platforms";
     homepage = "https://jimjag.github.io/epm/";
