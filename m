From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/11] pdf4qt: enable strictDeps and structuredAttrs
Date: Mon, 21 Dec 2026 12:52:32 +0000
Message-ID: <605511.patch.7824b40eb642@nixpkgs.nixlore.dev>
In-Reply-To: <605511@nixpkgs.nixlore.dev>
References: <605511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605511/commits/7824b40eb6424abc0d391a78af8190e37375e01c
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: T3 Code (Claude Opus 5.5)
---
 pkgs/by-name/pd/pdf4qt/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/pd/pdf4qt/package.nix b/pkgs/by-name/pd/pdf4qt/package.nix
index a28323500944..3e19b6002448 100644
--- a/pkgs/by-name/pd/pdf4qt/package.nix
+++ b/pkgs/by-name/pd/pdf4qt/package.nix
@@ -29,6 +29,9 @@ stdenv.mkDerivation (finalAttrs: {
     ./migrated_to_blend2d_0.21.x.patch
   ];
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
     cmake
     pkg-config
