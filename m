From: "Jussi Maki" <jussi.maki@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] ansible: add boto as dependency for s3 module
Date: Wed, 21 May 2014 07:43:56 +0000
Message-ID: <2711.patch.9ebb53c0e3b0@nixpkgs.nixlore.dev>
In-Reply-To: <2711@nixpkgs.nixlore.dev>
References: <2711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2711/commits/9ebb53c0e3b0bb391ff03cbc5a85ba80af494035
X-GitHub-Login: joamaki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/system/ansible/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/system/ansible/default.nix b/pkgs/tools/system/ansible/default.nix
index 241bd75fd292..7d96092a3ceb 100644
--- a/pkgs/tools/system/ansible/default.nix
+++ b/pkgs/tools/system/ansible/default.nix
@@ -20,7 +20,7 @@ pythonPackages.buildPythonPackage rec {
   dontPatchShebangs = true;
 
   propagatedBuildInputs = with pythonPackages; [
-    paramiko jinja2 pyyaml httplib2
+    paramiko jinja2 pyyaml httplib2 boto
   ];
 
   postFixup = ''
