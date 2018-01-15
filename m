From: "Ashley Gillman" <ashley.gillman@csiro.au>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] dcm2niix: cmake is native, style
Date: Mon, 15 Jan 2018 05:36:31 +0000
Message-ID: <33883.patch.245a67df8bc4@nixpkgs.nixlore.dev>
In-Reply-To: <33883@nixpkgs.nixlore.dev>
References: <33883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33883/commits/245a67df8bc4f6e1fa0ab40578c1b9668599a042
X-GitHub-Login: ashgillman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../science/biology/dcm2niix/default.nix      | 24 +++++++++----------
 1 file changed, 11 insertions(+), 13 deletions(-)

diff --git a/pkgs/applications/science/biology/dcm2niix/default.nix b/pkgs/applications/science/biology/dcm2niix/default.nix
index b1c66526b126..781ceb3df59e 100644
--- a/pkgs/applications/science/biology/dcm2niix/default.nix
+++ b/pkgs/applications/science/biology/dcm2niix/default.nix
@@ -4,32 +4,30 @@
 , libyamlcpp
 }:
 
-let
-  version = "v1.0.20170130";
-  sha256 = "1f2nzd8flp1rfn725bi64z7aw3ccxyyygzarxijw6pvgl476i532";
-
-in stdenv.mkDerivation rec {
+stdenv.mkDerivation rec {
+  version = "1.0.20170130";
   name = "dcm2niix-${version}";
 
   src = fetchFromGitHub {
-    inherit sha256;
     owner = "rordenlab";
     repo = "dcm2niix";
-    rev = version;
+    rev = "v${version}";
+    sha256 = "1f2nzd8flp1rfn725bi64z7aw3ccxyyygzarxijw6pvgl476i532";
   };
 
   enableParallelBuilding = true;
-  buildInputs = [ cmake libyamlcpp];
+  nativeBuildInputs = [ cmake ];
+  buildInputs = [ libyamlcpp ];
 
-  meta = {
+  meta = with stdenv.lib; {
     description = "dcm2niix DICOM to NIfTI converter";
     longDescription = ''
       dcm2niix is a designed to convert neuroimaging data from the
       DICOM format to the NIfTI format.
     '';
     homepage = https://www.nitrc.org/projects/dcm2nii;
-    license = stdenv.lib.licenses.bsd3;
-    maintainers = [ stdenv.lib.maintainers.ashgillman ];
-    platforms = stdenv.lib.platforms.linux;
-};
+    license = licenses.bsd3;
+    maintainers = [ maintainers.ashgillman ];
+    platforms = platforms.all;
+  };
 }
