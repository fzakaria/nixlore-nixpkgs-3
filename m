From: "Frederik Rietdijk" <fridh@fridh.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 21/41] pythonPackages.folium: add missing numpy runtime dependency
Date: Thu, 30 Aug 2018 15:58:30 +0000
Message-ID: <45792.patch.bed10284238c@nixpkgs.nixlore.dev>
In-Reply-To: <45792@nixpkgs.nixlore.dev>
References: <45792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45792/commits/bed10284238c96b3f7c17624d297516bede568c7
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/folium/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/folium/default.nix b/pkgs/development/python-modules/folium/default.nix
index e1c4306b1f80..7ff4a37d6d38 100644
--- a/pkgs/development/python-modules/folium/default.nix
+++ b/pkgs/development/python-modules/folium/default.nix
@@ -21,7 +21,7 @@ buildPythonPackage rec {
     sha256 = "08681be47b1861221bc7cf17b6e368a8d734db81682d716c22a11e839f47cb79";
   };
 
-  checkInputs = [ pytest numpy nbconvert pandas mock ];
+  checkInputs = [ pytest nbconvert pandas mock ];
   propagatedBuildInputs = [ jinja2 branca six requests numpy ];
 
   # No tests in archive
