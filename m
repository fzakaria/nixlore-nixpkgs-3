From: "Rimapus" <matthias.y@outlook.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] octo: enable structured attributes
Date: Wed, 30 Dec 2026 13:23:59 +0000
Message-ID: <609425.patch.fc1072985398@nixpkgs.nixlore.dev>
In-Reply-To: <609425@nixpkgs.nixlore.dev>
References: <609425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609425/commits/fc10729853981d5bb9a7f15ee47499043b3b209c
X-GitHub-Login: Rimapus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: OpenCode (hy4-flash-free)
---
 pkgs/by-name/oc/octo/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/oc/octo/package.nix b/pkgs/by-name/oc/octo/package.nix
index d7915a6811ab..a99ac466ff64 100644
--- a/pkgs/by-name/oc/octo/package.nix
+++ b/pkgs/by-name/oc/octo/package.nix
@@ -8,6 +8,8 @@
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
+  __structuredAttrs = true;
+
   pname = "octo";
   version = "2026.12.18";
 
