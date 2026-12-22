From: "rntpts" <git@rntpts.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] matrix-media-repo: enable structuredAttrs for asset-compiler
Date: Tue, 22 Dec 2026 21:53:22 +0000
Message-ID: <606165.patch.2bf160319fe7@nixpkgs.nixlore.dev>
In-Reply-To: <606165@nixpkgs.nixlore.dev>
References: <606165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606165/commits/2bf160319fe75ff9c2d8c00e96c69dddcabf2bab
X-GitHub-Login: rntpts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/matrix-media-repo/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ma/matrix-media-repo/package.nix b/pkgs/by-name/ma/matrix-media-repo/package.nix
index a286a26e2346..959191712d2b 100644
--- a/pkgs/by-name/ma/matrix-media-repo/package.nix
+++ b/pkgs/by-name/ma/matrix-media-repo/package.nix
@@ -29,6 +29,8 @@ let
     pname = "${pname}-compile_assets";
     inherit version src vendorHash;
 
+    __structuredAttrs = true;
+
     subPackages = [
       "cmd/utilities/compile_assets"
     ];
