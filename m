From: "rntpts" <git@rntpts.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] matrix-media-repo: enable structuredAttrs
Date: Tue, 22 Dec 2026 21:53:23 +0000
Message-ID: <606165.patch.243da2b80a27@nixpkgs.nixlore.dev>
In-Reply-To: <606165@nixpkgs.nixlore.dev>
References: <606165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606165/commits/243da2b80a2779a746e705dd251fa6bf5c06ba72
X-GitHub-Login: rntpts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/matrix-media-repo/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ma/matrix-media-repo/package.nix b/pkgs/by-name/ma/matrix-media-repo/package.nix
index 959191712d2b..65ae3dcdfabc 100644
--- a/pkgs/by-name/ma/matrix-media-repo/package.nix
+++ b/pkgs/by-name/ma/matrix-media-repo/package.nix
@@ -45,6 +45,8 @@ buildGoModule {
     vendorHash
     ;
 
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
     pkg-config
     asset-compiler
