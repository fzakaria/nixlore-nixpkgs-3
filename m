From: "Silvan Mosberger" <infinisil@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] pythonPackages.Wand: Fix imagemagick path
Date: Sun, 27 Jan 2019 11:37:49 +0000
Message-ID: <54689.patch.07c3f81aa600@nixpkgs.nixlore.dev>
In-Reply-To: <54689@nixpkgs.nixlore.dev>
References: <54689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54689/commits/07c3f81aa600a5ba4f90f820659a0ba703384b47
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/Wand/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/Wand/default.nix b/pkgs/development/python-modules/Wand/default.nix
index 601a86ea2cfd..cc958977b10d 100644
--- a/pkgs/development/python-modules/Wand/default.nix
+++ b/pkgs/development/python-modules/Wand/default.nix
@@ -28,7 +28,9 @@ in buildPythonPackage rec {
   inherit magick_wand_library imagemagick_library;
 
   postPatch = ''
-    substituteAllInPlace wand/api.py
+    substituteInPlace wand/api.py --replace \
+      "magick_home = os.environ.get('MAGICK_HOME')" \
+      "magick_home = '${imagemagick}'"
   '';
 
   # tests not included with pypi release
