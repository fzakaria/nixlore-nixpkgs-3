From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 085/100] mono_repo: remove redundant strictDeps / structuredAttrs
Date: Thu, 26 Nov 2026 14:41:53 +0000
Message-ID: <593662.patch.95d1b2d8cfe0@nixpkgs.nixlore.dev>
In-Reply-To: <593662@nixpkgs.nixlore.dev>
References: <593662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593662/commits/95d1b2d8cfe06c22aa729779a0134b18698c645f
X-GitHub-Login: Merded
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261126144153.ZXaMK75PntSfRWLeg5LV5BSX1yVu7SJndr4T8TfwcaY@z>

---
 pkgs/by-name/mo/mono_repo/package.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/by-name/mo/mono_repo/package.nix b/pkgs/by-name/mo/mono_repo/package.nix
index 1a59bdb618d9..d0cbfc2d1701 100644
--- a/pkgs/by-name/mo/mono_repo/package.nix
+++ b/pkgs/by-name/mo/mono_repo/package.nix
@@ -9,9 +9,6 @@ buildDartApplication (finalAttrs: {
   pname = "mono_repo";
   version = "6.6.3";
 
-  __structuredAttrs = true;
-  strictDeps = true;
-
   # Fetch the whole monorepo
   src = fetchFromGitHub {
     owner = "google";
