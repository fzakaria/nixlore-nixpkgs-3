From: "Matthew Bauer" <mjbauer95@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/9] wxmaxima: apply darwin patch
Date: Sun, 12 Jun 2016 19:59:11 +0000
Message-ID: <16192.patch.a2dc24cf0312@nixpkgs.nixlore.dev>
In-Reply-To: <16192@nixpkgs.nixlore.dev>
References: <16192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16192/commits/a2dc24cf03123e6f694b7d930b575afd838e6dcf
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- patch allows “Darwin” builds to work unbundled
---
 .../science/math/wxmaxima/darwin.patch        | 24 +++++++++++++++++++
 .../science/math/wxmaxima/default.nix         |  5 ++++
 2 files changed, 29 insertions(+)
 create mode 100644 pkgs/applications/science/math/wxmaxima/darwin.patch

diff --git a/pkgs/applications/science/math/wxmaxima/darwin.patch b/pkgs/applications/science/math/wxmaxima/darwin.patch
new file mode 100644
index 000000000000..e48c2071035c
--- /dev/null
+++ b/pkgs/applications/science/math/wxmaxima/darwin.patch
@@ -0,0 +1,24 @@
+diff --git a/src/Dirstructure.cpp b/src/Dirstructure.cpp
+index 25df904..cf348be 100644
+--- a/src/Dirstructure.cpp
++++ b/src/Dirstructure.cpp
+@@ -35,10 +35,6 @@ wxString Dirstructure::ResourcesDir()
+   else
+     exe = exe.Left(lastSlash + 1);
+   return exe;
+-#elif defined __WXMAC__
+-  wxString exe = wxStandardPaths::Get().GetExecutablePath();
+-  exe.Replace(wxT("MacOS/wxmaxima"), wxT("Resources/"));
+-  return exe;
+ #else
+   return Prefix()+wxT("/share/wxMaxima/");
+ #endif
+@@ -66,8 +62,6 @@ wxString Dirstructure::MaximaDefaultLocation()
+   wxFileName maxima(maximapath);
+   maxima.MakeAbsolute();
+   return maxima.GetFullPath();
+-#elif defined __WXMAC__
+-  return wxT("/Applications/Maxima.app");
+ #else
+   return wxT("maxima");
+ #endif
diff --git a/pkgs/applications/science/math/wxmaxima/default.nix b/pkgs/applications/science/math/wxmaxima/default.nix
index ebbe55b10d30..1af6b56ba947 100644
--- a/pkgs/applications/science/math/wxmaxima/default.nix
+++ b/pkgs/applications/science/math/wxmaxima/default.nix
@@ -18,6 +18,11 @@ stdenv.mkDerivation {
     ./bootstrap
   '';
 
+  patches = [
+    # needed to run wxmaxima outside of an app bundle
+    ./darwin.patch
+  ];
+
   nativeBuildInputs = [ autoconf automake texinfo gettext ];
 
   buildInputs = [wxGTK maxima makeWrapper];
