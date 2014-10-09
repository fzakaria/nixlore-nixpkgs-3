From: "Christopher Poole" <mail@christopherpoole.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/13] Using the Python wrapped version of VTK as a build dependancy of mayavi instead of the unwrapped version.
Date: Thu, 09 Oct 2014 07:08:35 +0000
Message-ID: <4430.patch.663f00dd1d56@nixpkgs.nixlore.dev>
In-Reply-To: <4430@nixpkgs.nixlore.dev>
References: <4430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4430/commits/663f00dd1d56673988cb3590308518a722f23657
X-GitHub-Login: christopherpoole
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 7ed8352badd0..33b92bc0fdb6 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5052,8 +5052,8 @@ let
       sha256 = "0ca8zpsxyram98a3k0xa1gw6wc2mxhmjirqxsh1169wc4cymf2ss";
     };     
     
-    buildInputs = [ numpy pkgs.vtk wxPython30 pyface configobj traitsui apptools envisage ];
-    propagatedBuildInputs = [ numpy pkgs.vtk wxPython30 pyface configobj traitsui apptools envisage ];
+    buildInputs = [ numpy pkgs.vtkWithPython wxPython30 pyface configobj traitsui apptools envisage ];
+    propagatedBuildInputs = [ numpy pkgs.vtkWithPython wxPython30 pyface configobj traitsui apptools envisage ];
   };
 
 
