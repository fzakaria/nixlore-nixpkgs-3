From: "Connor Grady" <connor.grady@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 29/57] mp4v2: 2.1.3 -> 2.1.4
Date: Sat, 26 Dec 2026 21:42:26 +0000
Message-ID: <607782.patch.5e7d61d726b4@nixpkgs.nixlore.dev>
In-Reply-To: <607782@nixpkgs.nixlore.dev>
References: <607782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607782/commits/5e7d61d726b4e72944a9613b792d464e5a9749e9
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 6139fa9967ec0c50d414266498fc83ebd1f7f599)
---
 pkgs/by-name/mp/mp4v2/package.nix | 18 ++----------------
 1 file changed, 2 insertions(+), 16 deletions(-)

diff --git a/pkgs/by-name/mp/mp4v2/package.nix b/pkgs/by-name/mp/mp4v2/package.nix
index bff5ba71fe7a..3d23b1ce7eaf 100644
--- a/pkgs/by-name/mp/mp4v2/package.nix
+++ b/pkgs/by-name/mp/mp4v2/package.nix
@@ -2,7 +2,6 @@
   autoreconfHook,
   dejagnu,
   fetchFromGitHub,
-  fetchpatch2,
   help2man,
   lib,
   nix-update-script,
@@ -17,28 +16,15 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "mp4v2";
-  version = "2.1.3";
+  version = "2.1.4";
 
   src = fetchFromGitHub {
     owner = "enzo1982";
     repo = "mp4v2";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-PzpfhufpOcnJhqbDw/pJb26dBlXb/Ojvdx7LicLHtZk=";
+    hash = "sha256-7MNKAsIc0ngCLkt7AZNIHQIL8PZFRpP/pSn62IsdCcQ=";
   };
 
-  patches = [
-    (fetchpatch2 {
-      name = "CVE-2023-33716+CVE-2023-33720.patch";
-      url = "https://github.com/enzo1982/mp4v2/commit/0f97a87685c8fcf9d7b9b21167265b21b1c34cc5.patch?full_index=1";
-      hash = "sha256-n2yt+zmHsWOSVPwrCJY67yKATISSPULKehzxo7FFwWY=";
-    })
-    (fetchpatch2 {
-      name = "CVE-2023-33717+CVE-2023-33718+CVE-2023-33719.patch";
-      url = "https://github.com/enzo1982/mp4v2/commit/c724815a541b763455ff38922af96f652627bce6.patch?full_index=1";
-      hash = "sha256-8l+TAHUWvWTa9fe0Vfy8g/7X4JTpdvT711UAfaOzIyY=";
-    })
-  ];
-
   outputs = [
     "out"
     "dev"
