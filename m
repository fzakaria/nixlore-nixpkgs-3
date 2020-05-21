From: "paperdigits" <paperdigits@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package displaycal broken in 20.03
Date: Thu, 21 May 2020 22:19:57 +0000
Message-ID: <88226.c632375625@nixpkgs.nixlore.dev>
In-Reply-To: <88226@nixpkgs.nixlore.dev>
References: <88226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/88226#issuecomment-632375625
X-GitHub-Login: paperdigits
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

sampson in IRC suggested the following patch, but the build still fails at the same point for me:
```
diff --git a/pkgs/applications/graphics/displaycal/default.nix b/pkgs/applications/graphics/displaycal/default.nix
index 7a99361a03d..dda3a6188af 100644
--- a/pkgs/applications/graphics/displaycal/default.nix
+++ b/pkgs/applications/graphics/displaycal/default.nix
@@ -13,15 +13,15 @@
 
 let
   inherit (python2.pkgs) buildPythonApplication wxPython numpy;
-in buildPythonApplication {
+in buildPythonApplication rec {
   pname = "displaycal";
-  version = "3.5.0.0";
+  version = "3.8.9.3";
 
   enableParallelBuilding = true;
 
   src = fetchurl {
-    url = "mirror://sourceforge/project/dispcalgui/release/3.5.0.0/DisplayCAL-3.5.0.0.tar.gz";
-    sha256 = "1j496sv8pbhby5hkkbp07k6bs3f7mb1l3dijmn2iga3kmix0fn5q";
+    url = "mirror://sourceforge/project/dispcalgui/release/${version}/DisplayCAL-${version}.tar.gz";
+    sha256 = "1sivi4q7sqsrc95qg5gh37bsm2761md4mpl89hflzwk6kyyxyd3w";
   };
 
   propagatedBuildInputs = [
@@ -42,7 +42,7 @@ in buildPythonApplication {
 
   preConfigure = ''
     mkdir dist
-    cp {misc,dist}/DisplayCAL.appdata.xml
+    cp {misc,dist}/net.displaycal.DisplayCAL.appdata.xml
     mkdir -p $out
     ln -s $out/share/DisplayCAL $out/Resources
   '';
```

The error when building the package is:
```
creating build/bdist.linux-x86_64/wheel/DisplayCAL-3.8.9.3.data/data/share/doc/displaycal/theme/slimbox2
copying /tmp/nix-build-displaycal-3.8.9.3.drv-0/DisplayCAL-3.8.9.3/theme/slimbox2/slimbox2.css -> build/bdist.linux-x86_64/wheel/DisplayCAL-3.8.9.3.data/data/share/doc/displaycal/theme/slimbox2
copying /tmp/nix-build-displaycal-3.8.9.3.drv-0/DisplayCAL-3.8.9.3/theme/slimbox2/slimbox2.js -> build/bdist.linux-x86_64/wheel/DisplayCAL-3.8.9.3.data/data/share/doc/displaycal/theme/slimbox2
error: can't copy '/tmp/nix-build-displaycal-3.8.9.3.drv-0/DisplayCAL-3.8.9.3/DisplayCAL/../dist/copyright': doesn't exist or not a regular file
builder for '/nix/store/c2hs2qf7bzy2nfh0qlb49jx31qy2v8q7-displaycal-3.8.9.3.drv' failed with exit code 1
error: build of '/nix/store/c2hs2qf7bzy2nfh0qlb49jx31qy2v8q7-displaycal-3.8.9.3.drv' failed
```
