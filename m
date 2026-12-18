From: "Benjamin Sparks" <b.sparks@alugha.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 086/100] python3Packages.tuf: substituteInPlace -> pythonRelaxBuildSystem for hatchling
Date: Fri, 18 Dec 2026 23:04:00 +0000
Message-ID: <604439.patch.4ce294f1feb3@nixpkgs.nixlore.dev>
In-Reply-To: <604439@nixpkgs.nixlore.dev>
References: <604439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604439/commits/4ce294f1feb39c88810da6b4f91dab311e2e840e
X-GitHub-Login: Merded
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/tuf/default.nix | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/tuf/default.nix b/pkgs/development/python-modules/tuf/default.nix
index 24ea5d44be46..3ec2ce5656d9 100644
--- a/pkgs/development/python-modules/tuf/default.nix
+++ b/pkgs/development/python-modules/tuf/default.nix
@@ -21,10 +21,7 @@ buildPythonPackage (finalAttrs: {
     hash = "sha256-pn1M3e3Vzu2CYp/3KXkreaHunr+Nblph0QBWAkTmrIE=";
   };
 
-  postPatch = ''
-    substituteInPlace pyproject.toml \
-      --replace-fail "hatchling==1.29.0" "hatchling"
-  '';
+  pythonRelaxBuildSystem = [ "hatchling" ];
 
   build-system = [ hatchling ];
 
