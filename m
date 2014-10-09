From: "Christopher Poole" <mail@christopherpoole.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/13] Added the mayavi Python package.
Date: Thu, 09 Oct 2014 07:08:33 +0000
Message-ID: <4430.patch.f341ff2befe8@nixpkgs.nixlore.dev>
In-Reply-To: <4430@nixpkgs.nixlore.dev>
References: <4430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4430/commits/f341ff2befe8192c0efd42d4dc5ee01e4d2792ca
X-GitHub-Login: christopherpoole
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index cad0ec688e63..7ed8352badd0 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5044,6 +5044,19 @@ let
   };
 
 
+  mayavi = buildPythonPackage {
+    name = "mayavi";
+    version = "4.3.1";
+    src = fetchurl {
+      url = "https://pypi.python.org/packages/source/m/mayavi/mayavi-4.3.1.tar.gz";
+      sha256 = "0ca8zpsxyram98a3k0xa1gw6wc2mxhmjirqxsh1169wc4cymf2ss";
+    };     
+    
+    buildInputs = [ numpy pkgs.vtk wxPython30 pyface configobj traitsui apptools envisage ];
+    propagatedBuildInputs = [ numpy pkgs.vtk wxPython30 pyface configobj traitsui apptools envisage ];
+  };
+
+
   mccabe = buildPythonPackage (rec {
     name = "mccabe-0.2.1";
 
