From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/9] kora-icon-theme: enable strictDeps and structuredAttrs
Date: Mon, 21 Dec 2026 12:27:25 +0000
Message-ID: <605494.patch.e5fde9086c04@nixpkgs.nixlore.dev>
In-Reply-To: <605494@nixpkgs.nixlore.dev>
References: <605494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605494/commits/e5fde9086c04c9c91c79c6faffd84c727b9f3c47
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: T3 Code (Claude Opus 5.5)
---
 pkgs/by-name/ko/kora-icon-theme/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/ko/kora-icon-theme/package.nix b/pkgs/by-name/ko/kora-icon-theme/package.nix
index 61f11515f6f8..405aedf74dbc 100644
--- a/pkgs/by-name/ko/kora-icon-theme/package.nix
+++ b/pkgs/by-name/ko/kora-icon-theme/package.nix
@@ -20,8 +20,12 @@ stdenvNoCC.mkDerivation rec {
     hash = "sha256-Oralfx5MzCzkx+c+zwtFp8q83oKrNINd/PmVeugNKGo=";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
     gtk3
+    hicolor-icon-theme # Setup hook symlinks inherited parent icon themes
   ];
 
   propagatedBuildInputs = [
