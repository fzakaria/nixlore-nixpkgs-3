From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] rbw: allow local networking on darwin
Date: Mon, 21 Dec 2026 13:02:16 +0000
Message-ID: <605519.patch.63b459c67714@nixpkgs.nixlore.dev>
In-Reply-To: <605519@nixpkgs.nixlore.dev>
References: <605519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605519/commits/63b459c677147e56e11b6d00669a435314810592
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: T3 Code (Claude Opus 5.5)
---
 pkgs/by-name/rb/rbw/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/rb/rbw/package.nix b/pkgs/by-name/rb/rbw/package.nix
index 8fadd26c3026..f39634a5aa74 100644
--- a/pkgs/by-name/rb/rbw/package.nix
+++ b/pkgs/by-name/rb/rbw/package.nix
@@ -72,6 +72,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
       --replace pass ${pass}/bin/pass
   '';
 
+  __darwinAllowLocalNetworking = true;
+
   meta = {
     description = "Unofficial command line client for Bitwarden";
     homepage = "https://github.com/TimotheFCN/rbw-ng";
