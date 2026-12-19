From: "Defelo" <mail@defelo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] uiua{,-unstable}: enable __structuredAttrs
Date: Sat, 19 Dec 2026 12:59:13 +0000
Message-ID: <604640.patch.22d02fc77ffc@nixpkgs.nixlore.dev>
In-Reply-To: <604640@nixpkgs.nixlore.dev>
References: <604640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604640/commits/22d02fc77ffc47413d7f84f946cb90c2eeb31818
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ui/uiua/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ui/uiua/package.nix b/pkgs/by-name/ui/uiua/package.nix
index 03d3930315b6..0e9ef3909834 100644
--- a/pkgs/by-name/ui/uiua/package.nix
+++ b/pkgs/by-name/ui/uiua/package.nix
@@ -42,6 +42,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
     postPatch
     ;
 
+  __structuredAttrs = true;
+
   src = fetchFromGitHub {
     owner = "uiua-lang";
     repo = "uiua";
