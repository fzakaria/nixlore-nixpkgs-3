From: "Daniel Vianna" <dmlvianna@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/25] pytest-testmon: fix buildInputs, propagatedBuildInputs and checkPhase
Date: Wed, 12 Jun 2019 02:04:42 +0000
Message-ID: <63007.patch.97752d7e9d02@nixpkgs.nixlore.dev>
In-Reply-To: <63007@nixpkgs.nixlore.dev>
References: <63007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63007/commits/97752d7e9d02da962a1c50d7233f88e3934aaa67
X-GitHub-Login: pasunboneleve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pytest-testmon/default.nix          | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/pytest-testmon/default.nix b/pkgs/development/python-modules/pytest-testmon/default.nix
index 3a7ac05d0a20..92b3565e1403 100644
--- a/pkgs/development/python-modules/pytest-testmon/default.nix
+++ b/pkgs/development/python-modules/pytest-testmon/default.nix
@@ -15,11 +15,11 @@ buildPythonPackage rec {
     sha256 = "df00594e55f8f8f826e0e345dc23863ebac066eb749f8229c515a0373669c5bb";
   };
 
-  buildInputs = with pythonPackages; [ pytest coverage ];
-  checkPhase = ''
-    pytest test
-  '';
-  doCheck = false;
+  buildInputs = with pythonPackages; [ pytest ];
+  propagatedBuildInputs = with pythonPackages; [ coverage ];
+  checkPhase = with pythonPackages; ''
+    ${pytest}/bin/pytest test
+    '';
 
   meta = with lib; {
     homepage = "https://github.com/tarpas/pytest-testmon/";
