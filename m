From: "zimbatm" <zimbatm@zimbatm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/9] pythonPackages.sipsimple: 3.4.2 -> 2.5.0
Date: Mon, 20 May 2019 17:00:33 +0000
Message-ID: <61756.patch.8d551d43e04c@nixpkgs.nixlore.dev>
In-Reply-To: <61756@nixpkgs.nixlore.dev>
References: <61756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61756/commits/8d551d43e04c836ce4f757e792b433ef2b45e503
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/sipsimple/default.nix | 8 ++------
 1 file changed, 2 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/sipsimple/default.nix b/pkgs/development/python-modules/sipsimple/default.nix
index 29e278c211ab..40af9bd0f19b 100644
--- a/pkgs/development/python-modules/sipsimple/default.nix
+++ b/pkgs/development/python-modules/sipsimple/default.nix
@@ -14,21 +14,17 @@
 
 buildPythonPackage rec {
   pname = "sipsimple";
-  version = "3.4.2";
+  version = "3.5.0";
   disabled = isPy3k;
 
   src = fetchFromGitHub {
     owner = "AGProjects";
     repo = "python-sipsimple";
     rev = "release-${version}";
-    sha256 = "094xf343d6zjhg9jwbm3dr74zq264cyqnn22byvm2m88lnagmhmr";
+    hash = "sha256-sH4oDMdhh01RTxiUReussWCVvOl3T7DhruthK8GK/M4=";
   };
 
   preConfigure = ''
-    # TODO: Executable bits are set by upstream with the next release
-    # see AGProjects/python-sipsimple/commit/a36d66cf758afb43c59f7ac48b193c4148eb1848
-    chmod +x ./deps/pjsip/configure ./deps/pjsip/aconfigure
-
     export LD=$CC
   '';
 
