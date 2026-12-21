From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] mealie: allow local networking on darwin
Date: Mon, 21 Dec 2026 13:05:25 +0000
Message-ID: <605522.patch.fcb06a7f4d6b@nixpkgs.nixlore.dev>
In-Reply-To: <605522@nixpkgs.nixlore.dev>
References: <605522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605522/commits/fcb06a7f4d6bcc968bf1e33ca9f2a542014c37b3
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: T3 Code (Claude Opus 5.5)
---
 pkgs/by-name/me/mealie/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/me/mealie/package.nix b/pkgs/by-name/me/mealie/package.nix
index 848a8450e3b3..554eff50c867 100644
--- a/pkgs/by-name/me/mealie/package.nix
+++ b/pkgs/by-name/me/mealie/package.nix
@@ -165,6 +165,8 @@ pythonpkgs.buildPythonApplication (finalAttrs: {
     finalAttrs.passthru.frontend
   ];
 
+  __darwinAllowLocalNetworking = true;
+
   nativeCheckInputs = with pythonpkgs; [
     freezegun
     httpx2
