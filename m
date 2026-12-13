From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] jextract: allow local networking on darwin
Date: Sun, 13 Dec 2026 20:27:06 +0000
Message-ID: <602002.patch.80bd9f65cb52@nixpkgs.nixlore.dev>
In-Reply-To: <602002@nixpkgs.nixlore.dev>
References: <602002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602002/commits/80bd9f65cb52473715e4c618f4109aaac7a53f05
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: T3 Code (Claude Opus 5.5)
---
 pkgs/by-name/je/jextract/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/je/jextract/package.nix b/pkgs/by-name/je/jextract/package.nix
index 109d3ebb3b14..96535a04073a 100644
--- a/pkgs/by-name/je/jextract/package.nix
+++ b/pkgs/by-name/je/jextract/package.nix
@@ -33,6 +33,8 @@ stdenv.mkDerivation {
     ./copy_lib_clang.patch
   ];
 
+  __darwinAllowLocalNetworking = true;
+
   doCheck = true;
 
   gradleCheckTask = "verify";
