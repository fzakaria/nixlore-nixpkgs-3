From: "YoshiRulz" <OSSYoshiRulz+git@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] wine: Add `tools` output
Date: Fri, 18 Oct 2024 12:21:16 +0000
Message-ID: <349524.patch.d3ca72862782@nixpkgs.nixlore.dev>
In-Reply-To: <349524@nixpkgs.nixlore.dev>
References: <349524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349524/commits/d3ca72862782e4f3ef2a6fb2fcb8916f515b30c9
X-GitHub-Login: YoshiRulz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/emulators/wine/base.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/emulators/wine/base.nix b/pkgs/applications/emulators/wine/base.nix
index 2ee370d9a0b0..ad2cf5e04c66 100644
--- a/pkgs/applications/emulators/wine/base.nix
+++ b/pkgs/applications/emulators/wine/base.nix
@@ -134,6 +134,8 @@ stdenv.mkDerivation (
 
     pname = prevName + pnameSuffix;
 
+    outputs = [ "out" "tools" ];
+
     # Fixes "Compiler cannot create executables" building wineWow with mingwSupport
     strictDeps = true;
 
@@ -333,7 +335,11 @@ stdenv.mkDerivation (
       let
         links = prefix: pkg: "ln -s ${pkg} $out/${prefix}/${pkg.name}";
       in
-      lib.optionalString embedInstallers ''
+      ''
+        mkdir -p "$tools"
+        cp -avT tools "$tools/tools" # not a typo; grep `/configure` for `$wine_cv_toolsdir`
+      ''
+      + lib.optionalString embedInstallers ''
         mkdir -p $out/share/wine/gecko $out/share/wine/mono/
         ${lib.strings.concatStringsSep "\n" (
           (map (links "share/wine/gecko") geckos) ++ (map (links "share/wine/mono") monos)
