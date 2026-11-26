From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 082/100] localsend: remove redundant strictDeps
Date: Thu, 26 Nov 2026 14:41:50 +0000
Message-ID: <593662.patch.54da65fd5278@nixpkgs.nixlore.dev>
In-Reply-To: <593662@nixpkgs.nixlore.dev>
References: <593662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593662/commits/54da65fd527845bc97049ec3623f2b4cb1b4c901
X-GitHub-Login: Merded
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261126144150.0HDEIWzY8lGfqPZomMsOcZGqUnxAUa4wIT4tJonwnCU@z>

---
 pkgs/by-name/lo/localsend/linux.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/lo/localsend/linux.nix b/pkgs/by-name/lo/localsend/linux.nix
index 5af1a024f2ed..bc2831db0ccf 100644
--- a/pkgs/by-name/lo/localsend/linux.nix
+++ b/pkgs/by-name/lo/localsend/linux.nix
@@ -26,8 +26,6 @@
 flutter341.buildFlutterApplication (finalAttrs: {
   inherit pname version;
 
-  strictDeps = true;
-
   src = fetchFromGitHub {
     owner = "localsend";
     repo = "localsend";
