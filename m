From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/9] reversal-icon-theme: enable strictDeps and structuredAttrs
Date: Mon, 21 Dec 2026 12:27:29 +0000
Message-ID: <605494.patch.61a4cbe1fc19@nixpkgs.nixlore.dev>
In-Reply-To: <605494@nixpkgs.nixlore.dev>
References: <605494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605494/commits/61a4cbe1fc195a34972d872189ca5610577ecdb8
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: T3 Code (Claude Opus 5.5)
---
 pkgs/by-name/re/reversal-icon-theme/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/re/reversal-icon-theme/package.nix b/pkgs/by-name/re/reversal-icon-theme/package.nix
index ef7cfcf649c8..49896a86075b 100644
--- a/pkgs/by-name/re/reversal-icon-theme/package.nix
+++ b/pkgs/by-name/re/reversal-icon-theme/package.nix
@@ -43,9 +43,13 @@ lib.checkListOfEnum "${pname}: color variants"
       hash = "sha256-ahnp25wTCTrOtJUbAIv7vvVC2am+idEokoRomRe5aKU=";
     };
 
+    strictDeps = true;
+    __structuredAttrs = true;
+
     nativeBuildInputs = [
       gtk3
       jdupes
+      hicolor-icon-theme # Setup hook symlinks inherited parent icon themes
     ];
 
     propagatedBuildInputs = [
