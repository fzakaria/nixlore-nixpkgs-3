From: "Dennis Wuitz" <dennish@wuitz.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gradient: fix build by removing git-url-parse
Date: Fri, 25 Dec 2026 11:42:51 +0000
Message-ID: <607198.patch.730adc5248e9@nixpkgs.nixlore.dev>
In-Reply-To: <607198@nixpkgs.nixlore.dev>
References: <607198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607198/commits/730adc5248e940b5e42dd8b2ae9e920f1deacad2
X-GitHub-Login: DerDennisOP
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gr/gradient/package.nix | 12 +++++++++++-
 1 file changed, 11 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/gr/gradient/package.nix b/pkgs/by-name/gr/gradient/package.nix
index 979120dfee80..addf4bd5d162 100644
--- a/pkgs/by-name/gr/gradient/package.nix
+++ b/pkgs/by-name/gr/gradient/package.nix
@@ -4,6 +4,7 @@
   callPackage,
   e2fsprogs,
   fetchFromGitHub,
+  fetchpatch2,
   gitMinimal,
   libgit2,
   libssh2,
@@ -32,7 +33,16 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   sourceRoot = "${finalAttrs.src.name}/backend";
 
-  cargoHash = "sha256-S2NIBmoNwrq1abBzhuNyOjWcsURTKrhXEjni8bNg3V0=";
+  # Remove with the next release.
+  cargoPatches = [
+    (fetchpatch2 {
+      url = "https://github.com/wavelens/gradient/commit/f76d4792a52b16bb868e05d2b56f8d17332c45ea.patch?full_index=1";
+      relative = "backend";
+      hash = "sha256-IczbqgOi80HVgY3zjfJFu/mN4die4yvY/Y5oyewLRwY=";
+    })
+  ];
+
+  cargoHash = "sha256-p0Xlfy/tdpNtN3Rdduc8Q8BL1z6Vhs5sqU/wxjbNxzk=";
 
   nativeBuildInputs = [
     pkg-config
