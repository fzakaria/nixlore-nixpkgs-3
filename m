From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] procyon: allow local networking on darwin
Date: Sun, 13 Dec 2026 20:27:10 +0000
Message-ID: <602002.patch.ec47a0025fea@nixpkgs.nixlore.dev>
In-Reply-To: <602002@nixpkgs.nixlore.dev>
References: <602002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602002/commits/ec47a0025fea01b22d27013f2dceaf265a29975b
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: T3 Code (Claude Opus 5.5)
---
 pkgs/by-name/pr/procyon/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/pr/procyon/package.nix b/pkgs/by-name/pr/procyon/package.nix
index 51e70d41c56f..12bd9feffd95 100644
--- a/pkgs/by-name/pr/procyon/package.nix
+++ b/pkgs/by-name/pr/procyon/package.nix
@@ -63,6 +63,8 @@ stdenv.mkDerivation rec {
       --add-flags "-jar $out/share/procyon/procyon-decompiler.jar"
   '';
 
+  __darwinAllowLocalNetworking = true;
+
   meta = {
     description = "Suite of Java metaprogramming tools including a Java decompiler";
     homepage = "https://github.com/mstrobel/procyon/";
