From: "Fritz Otlinghaus" <scriptkiddi@fap-studios.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] Update pkgs/development/python-modules/androidtv/default.nix
Date: Mon, 23 Dec 2019 13:26:42 +0000
Message-ID: <76260.patch.0779bcf9637d@nixpkgs.nixlore.dev>
In-Reply-To: <76260@nixpkgs.nixlore.dev>
References: <76260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76260/commits/0779bcf9637d627aef89efaa9764ddb39d9f8927
X-GitHub-Login: Scriptkiddi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-Authored-By: Jon <jonringer@users.noreply.github.com>
---
 pkgs/development/python-modules/androidtv/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/androidtv/default.nix b/pkgs/development/python-modules/androidtv/default.nix
index e73a2beb5aba..014965b2e2ab 100644
--- a/pkgs/development/python-modules/androidtv/default.nix
+++ b/pkgs/development/python-modules/androidtv/default.nix
@@ -13,7 +13,9 @@ buildPythonPackage rec {
 
   propagatedBuildInputs = [ adb-shell pure-python-adb ];
 
-  checkInputs = [ pytest ];
+  checkInputs = [
+    pytest
+  ] ++ lib.optionals isPy27 [ mock ];
 
   checkPhase = ''
     pytest tests/
