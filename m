From: "MMesch" <MMesch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] pythonPackages.geopy: enable python3 support
Date: Mon, 10 Dec 2018 18:05:21 +0000
Message-ID: <51839.patch.573109b23877@nixpkgs.nixlore.dev>
In-Reply-To: <51839@nixpkgs.nixlore.dev>
References: <51839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51839/commits/573109b2387773d01d0ed5f132453748d05926f3
X-GitHub-Login: MMesch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/geopy/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/geopy/default.nix b/pkgs/development/python-modules/geopy/default.nix
index 299a182d6c06..9ab3c24cfe93 100644
--- a/pkgs/development/python-modules/geopy/default.nix
+++ b/pkgs/development/python-modules/geopy/default.nix
@@ -11,7 +11,7 @@
 buildPythonPackage rec {
   pname = "geopy";
   version = "1.18.0";
-  disabled = !isPy27;
+  disabled = false;
 
   src = fetchPypi {
     inherit pname version;
