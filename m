From: "Yury G. Kudryashov" <urkud@urkud.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.qtconsole: fix compile
Date: Fri, 08 May 2020 09:30:04 +0000
Message-ID: <87250.patch.53dda07ee031@nixpkgs.nixlore.dev>
In-Reply-To: <87250@nixpkgs.nixlore.dev>
References: <87250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87250/commits/53dda07ee03174eab3652697112b1963c9455cae
X-GitHub-Login: urkud
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It now depends on `qtpy`.
---
 pkgs/development/python-modules/qtconsole/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/qtconsole/default.nix b/pkgs/development/python-modules/qtconsole/default.nix
index 6d3899e32e7f..0a932729ff35 100644
--- a/pkgs/development/python-modules/qtconsole/default.nix
+++ b/pkgs/development/python-modules/qtconsole/default.nix
@@ -10,6 +10,7 @@
 , pygments
 , ipykernel
 , pyqt5
+, qtpy
 }:
 
 buildPythonPackage rec {
@@ -22,7 +23,7 @@ buildPythonPackage rec {
   };
 
   checkInputs = [ nose ] ++ lib.optionals isPy27 [mock];
-  propagatedBuildInputs = [traitlets jupyter_core jupyter_client pygments ipykernel pyqt5];
+  propagatedBuildInputs = [traitlets jupyter_core jupyter_client pygments ipykernel pyqt5 qtpy];
 
   # : cannot connect to X server
   doCheck = false;
