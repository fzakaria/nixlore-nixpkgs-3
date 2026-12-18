From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 055/100] cgreen: set __structuredAttrs, strictDeps
Date: Fri, 18 Dec 2026 23:03:29 +0000
Message-ID: <604439.patch.5e7ba7eba10e@nixpkgs.nixlore.dev>
In-Reply-To: <604439@nixpkgs.nixlore.dev>
References: <604439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604439/commits/5e7ba7eba10ead84dc94fb099646ed4635571363
X-GitHub-Login: Merded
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
