From: "Daniel Vianna" <dmlvianna@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/25] pytest-testmon: remove pythonPackages
Date: Wed, 12 Jun 2019 02:04:45 +0000
Message-ID: <63007.patch.3460674a2828@nixpkgs.nixlore.dev>
In-Reply-To: <63007@nixpkgs.nixlore.dev>
References: <63007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63007/commits/3460674a2828c7466465ae720b752689ac83dd29
X-GitHub-Login: pasunboneleve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pytest-testmon/default.nix            | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/pytest-testmon/default.nix b/pkgs/development/python-modules/pytest-testmon/default.nix
index 92b3565e1403..9bf9cf3d3c03 100644
--- a/pkgs/development/python-modules/pytest-testmon/default.nix
+++ b/pkgs/development/python-modules/pytest-testmon/default.nix
@@ -15,10 +15,11 @@ buildPythonPackage rec {
     sha256 = "df00594e55f8f8f826e0e345dc23863ebac066eb749f8229c515a0373669c5bb";
   };
 
-  buildInputs = with pythonPackages; [ pytest ];
-  propagatedBuildInputs = with pythonPackages; [ coverage ];
-  checkPhase = with pythonPackages; ''
-    ${pytest}/bin/pytest test
+  buildInputs = [ pytest ];
+  propagatedBuildInputs = [ coverage ];
+  checkInputs = [ pytest ];
+  checkPhase = ''
+    pytest test
     '';
 
   meta = with lib; {
