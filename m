From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] java-hamcrest: allow local networking on darwin
Date: Sun, 13 Dec 2026 20:27:09 +0000
Message-ID: <602002.patch.5447d41cb140@nixpkgs.nixlore.dev>
In-Reply-To: <602002@nixpkgs.nixlore.dev>
References: <602002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602002/commits/5447d41cb1406e4a6384d5015966c23ee7246216
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: T3 Code (Claude Opus 5.5)
---
 pkgs/by-name/ja/java-hamcrest/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ja/java-hamcrest/package.nix b/pkgs/by-name/ja/java-hamcrest/package.nix
index ffb5e6969d47..08f2d145c71b 100644
--- a/pkgs/by-name/ja/java-hamcrest/package.nix
+++ b/pkgs/by-name/ja/java-hamcrest/package.nix
@@ -32,6 +32,8 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     runHook postInstall
   '';
 
+  __darwinAllowLocalNetworking = true;
+
   meta = {
     homepage = "https://hamcrest.org/JavaHamcrest/";
     description = "Java library containing matchers that can be combined to create flexible expressions of intent";
