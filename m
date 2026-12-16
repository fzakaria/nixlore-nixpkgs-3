From: "rntpts" <git@rntpts.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fastly: enable structuredAttrs
Date: Wed, 16 Dec 2026 19:19:11 +0000
Message-ID: <603366.patch.684196f6152f@nixpkgs.nixlore.dev>
In-Reply-To: <603366@nixpkgs.nixlore.dev>
References: <603366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603366/commits/684196f6152f4cf7df7430a6a3ed1c43ba6bfb55
X-GitHub-Login: rntpts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fa/fastly/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/fa/fastly/package.nix b/pkgs/by-name/fa/fastly/package.nix
index 35f2b1fb6fdf..fdbecd1ffcfd 100644
--- a/pkgs/by-name/fa/fastly/package.nix
+++ b/pkgs/by-name/fa/fastly/package.nix
@@ -13,6 +13,8 @@ buildGoModule (finalAttrs: {
   pname = "fastly";
   version = "17.3.0";
 
+  __structuredAttrs = true;
+
   src = fetchFromGitHub {
     owner = "fastly";
     repo = "cli";
