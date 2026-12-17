From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] cgreen: set __structuredAttrs, strictDeps
Date: Thu, 17 Dec 2026 22:24:50 +0000
Message-ID: <603975.patch.9f8b9e31f0e7@nixpkgs.nixlore.dev>
In-Reply-To: <603975@nixpkgs.nixlore.dev>
References: <603975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603975/commits/9f8b9e31f0e76dddc5cc2317e07e3c0d6290c231
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cg/cgreen/package.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/cg/cgreen/package.nix b/pkgs/by-name/cg/cgreen/package.nix
index 916dc8925837..1d00517977dc 100644
--- a/pkgs/by-name/cg/cgreen/package.nix
+++ b/pkgs/by-name/cg/cgreen/package.nix
@@ -11,11 +11,14 @@ stdenv.mkDerivation (finalAttrs: {
   pname = "cgreen";
   version = "1.7.2";
 
+  __structuredAttrs = true;
+  strictDeps = true;
+
   src = fetchFromGitHub {
     owner = "cgreen-devs";
     repo = "cgreen";
-    rev = finalAttrs.version;
-    sha256 = "sha256-7wdVMIRLMUopL8cNEtOjpb+Y78kBcR60m4rgJQgjDjg=";
+    tag = finalAttrs.version;
+    hash = "sha256-7wdVMIRLMUopL8cNEtOjpb+Y78kBcR60m4rgJQgjDjg=";
   };
 
   nativeBuildInputs = [ cmake ];
