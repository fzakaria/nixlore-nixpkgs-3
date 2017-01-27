From: "Frederik Rietdijk" <fridh@fridh.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/8] setuptools bump to 35.0.0
Date: Fri, 27 Jan 2017 17:58:53 +0000
Message-ID: <22210.patch.978c2f1750f6@nixpkgs.nixlore.dev>
In-Reply-To: <22210@nixpkgs.nixlore.dev>
References: <22210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22210/commits/978c2f1750f6cf97bdd95196807b487cc89b4dac
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/setuptools/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/setuptools/default.nix b/pkgs/development/python-modules/setuptools/default.nix
index 933d92a0c365..ad4b65185466 100644
--- a/pkgs/development/python-modules/setuptools/default.nix
+++ b/pkgs/development/python-modules/setuptools/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage rec {
   pname = "setuptools";
-  version = "34.3.2";
+  version = "35.0.0";
   name = "${pname}-${version}";
 
   format = "wheel";       # Wheel required for bootstrapping setuptools.
   catchConflicts = false; # For bootstrapping
   src = fetchPypi {
     inherit pname version format;
-    sha256 = "6483f8412313ec787fa71379147a4605d3b1cc303c3648d02542a9160d3db72b";
+    sha256 = "b427014a0cf196e57727e141899c20381051233094783aa6274780a100eb65d9";
   };
 
   propagatedBuildInputs = [ appdirs six packaging ];
