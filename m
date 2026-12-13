From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] simple-binary-encoding: allow local networking on darwin
Date: Sun, 13 Dec 2026 20:27:08 +0000
Message-ID: <602002.patch.226f9b20e7f6@nixpkgs.nixlore.dev>
In-Reply-To: <602002@nixpkgs.nixlore.dev>
References: <602002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602002/commits/226f9b20e7f696892fb1c3a6aa0e2d3da14590ce
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: T3 Code (Claude Opus 5.5)
---
 pkgs/by-name/si/simple-binary-encoding/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/si/simple-binary-encoding/package.nix b/pkgs/by-name/si/simple-binary-encoding/package.nix
index e0b45e92a2c1..2175e3f899aa 100644
--- a/pkgs/by-name/si/simple-binary-encoding/package.nix
+++ b/pkgs/by-name/si/simple-binary-encoding/package.nix
@@ -38,6 +38,8 @@ stdenv.mkDerivation (finalAttrs: {
   gradleBuildTask = "build";
   enableParallelBuilding = false;
 
+  __darwinAllowLocalNetworking = true;
+
   doCheck = true;
   enableParallelChecking = false;
   gradleCheckTask = "runJavaExamples";
