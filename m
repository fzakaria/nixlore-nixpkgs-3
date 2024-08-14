From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] itchiodl: remove clint dependency
Date: Wed, 14 Aug 2024 04:17:54 +0000
Message-ID: <334535.patch.d329a8409188@nixpkgs.nixlore.dev>
In-Reply-To: <334535@nixpkgs.nixlore.dev>
References: <334535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334535/commits/d329a84091888af7f1405aaa0d92a86dc84744b6
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/it/itchiodl/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/it/itchiodl/package.nix b/pkgs/by-name/it/itchiodl/package.nix
index 7df0ac70b8e9..c38d4cb985e5 100644
--- a/pkgs/by-name/it/itchiodl/package.nix
+++ b/pkgs/by-name/it/itchiodl/package.nix
@@ -23,10 +23,11 @@ python3Packages.buildPythonApplication (finalAttrs: {
 
   propagatedBuildInputs = with python3Packages; [
     beautifulsoup4
-    clint
     requests
   ];
 
+  pythonRemoveDeps = [ "clint" ]; # unused upstream
+
   meta = {
     homepage = "https://github.com/Emersont1/itchio";
     description = "itch.io download tool";
