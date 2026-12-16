From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] spirv-tools: enable structuredAttrs
Date: Wed, 16 Dec 2026 00:11:43 +0000
Message-ID: <603006.patch.ae3920066c68@nixpkgs.nixlore.dev>
In-Reply-To: <603006@nixpkgs.nixlore.dev>
References: <603006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603006/commits/ae3920066c68c6ce4163d24588157574c8593e31
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sp/spirv-tools/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/sp/spirv-tools/package.nix b/pkgs/by-name/sp/spirv-tools/package.nix
index dbb7ae2e6f78..993b1788c7df 100644
--- a/pkgs/by-name/sp/spirv-tools/package.nix
+++ b/pkgs/by-name/sp/spirv-tools/package.nix
@@ -84,6 +84,8 @@ stdenv.mkDerivation (finalAttrs: {
     "spirv-tools-test_spirv_unit_test_tools_objdump"
   ];
 
+  __structuredAttrs = true;
+
   meta = {
     description = "SPIR-V Tools project provides an API and commands for processing SPIR-V modules";
     homepage = "https://github.com/KhronosGroup/SPIRV-Tools";
