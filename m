From: "lion" <lion.schink@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] puddletag: fix build, migrate to pyproject
Date: Sat, 02 Jan 2027 15:59:30 +0000
Message-ID: <610665.patch.b9fc2da66e0b@nixpkgs.nixlore.dev>
In-Reply-To: <610665@nixpkgs.nixlore.dev>
References: <610665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610665/commits/b9fc2da66e0b9fb7cd51fe19ec2ce23228eba402
X-GitHub-Login: lionmi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pu/puddletag/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/pu/puddletag/package.nix b/pkgs/by-name/pu/puddletag/package.nix
index 39435e10899b..532269224678 100644
--- a/pkgs/by-name/pu/puddletag/package.nix
+++ b/pkgs/by-name/pu/puddletag/package.nix
@@ -12,7 +12,7 @@ in
 python3.pkgs.buildPythonApplication (finalAttrs: {
   pname = "puddletag";
   version = "2.5.0";
-  format = "setuptools";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "puddletag";
@@ -49,6 +49,8 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
     wrapQtAppsHook
   ];
 
+  build-system = [ python3.pkgs.setuptools ];
+
   dependencies = with python3.pkgs; [
     configobj
     levenshtein
