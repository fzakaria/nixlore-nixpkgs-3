From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] coal: enable __structuredAttrs
Date: Wed, 30 Dec 2026 08:51:15 +0000
Message-ID: <609341.patch.8f2a7c2ec721@nixpkgs.nixlore.dev>
In-Reply-To: <609341@nixpkgs.nixlore.dev>
References: <609341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609341/commits/8f2a7c2ec7212b87d62a0f7a34c46128cb2f3a97
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/coal/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/co/coal/package.nix b/pkgs/by-name/co/coal/package.nix
index daacc4ace291..fb6fdb3e1e16 100644
--- a/pkgs/by-name/co/coal/package.nix
+++ b/pkgs/by-name/co/coal/package.nix
@@ -15,6 +15,9 @@ stdenv.mkDerivation (finalAttrs: {
   pname = "coal";
   version = "3.0.4";
 
+  __structuredAttrs = true;
+  strictDeps = true;
+
   src = fetchFromGitHub {
     owner = "coal-library";
     repo = "coal";
@@ -22,7 +25,6 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-lCTybqJPP7CuqdACjzuiR/kufu6fJxKhpa71/Z3oWXA=";
   };
 
-  strictDeps = true;
   patches = [
     # Fix an out-of-bounds read in OcTree::tobytes() that crashes on Darwin.
     # https://github.com/coal-library/coal/issues/835
