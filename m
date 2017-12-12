From: "makefu" <github@syntax-fehler.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/39] oslo-config: remove requirements patch
Date: Tue, 12 Dec 2017 15:17:47 +0000
Message-ID: <32602.patch.a34c2ff2fbf2@nixpkgs.nixlore.dev>
In-Reply-To: <32602@nixpkgs.nixlore.dev>
References: <32602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32602/commits/a34c2ff2fbf2ca97bde79024038b9d4dcc83ec4f
X-GitHub-Login: makefu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/oslo-config/default.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/pkgs/development/python-modules/oslo-config/default.nix b/pkgs/development/python-modules/oslo-config/default.nix
index 4e95c7fc33b7..34a28b6eed61 100644
--- a/pkgs/development/python-modules/oslo-config/default.nix
+++ b/pkgs/development/python-modules/oslo-config/default.nix
@@ -25,10 +25,6 @@ buildPythonPackage rec {
   propagatedBuildInputs = [ pbr six netaddr stevedore debtcollector rfc3986 pyyaml oslo-i18n ];
   checkInputs = [ mock bandit reno openstackdocstheme sphinx coverage oslotest ];
 
-  postPatch = ''
-    substituteInPlace requirements.txt --replace "argparse" ""
-  '';
-
   meta = with lib; {
     description = "Oslo Configuration API";
     homepage = "https://docs.openstack.org/oslo.config/latest/";
