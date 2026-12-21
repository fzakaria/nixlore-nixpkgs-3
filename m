From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/9] papirus-maia-icon-theme: enable strictDeps and structuredAttrs
Date: Mon, 21 Dec 2026 12:27:27 +0000
Message-ID: <605494.patch.3c8c866345af@nixpkgs.nixlore.dev>
In-Reply-To: <605494@nixpkgs.nixlore.dev>
References: <605494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605494/commits/3c8c866345af0ecf1c7d9cf32628f0748a107306
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: T3 Code (Claude Opus 5.5)
---
 pkgs/by-name/pa/papirus-maia-icon-theme/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/pa/papirus-maia-icon-theme/package.nix b/pkgs/by-name/pa/papirus-maia-icon-theme/package.nix
index 59192814017d..d95b3bbf3261 100644
--- a/pkgs/by-name/pa/papirus-maia-icon-theme/package.nix
+++ b/pkgs/by-name/pa/papirus-maia-icon-theme/package.nix
@@ -20,9 +20,13 @@ stdenv.mkDerivation {
     sha256 = "0d6lvdg5nw5wfaq8lxszcws174vg12ywkrqzn6czimhmhp48jf5p";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
     cmake
     gtk3
+    hicolor-icon-theme # Setup hook symlinks inherited parent icon themes
   ];
 
   propagatedBuildInputs = [
