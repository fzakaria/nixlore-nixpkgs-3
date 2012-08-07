From: "Corey O'Connor" <coreyoconnor@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/13] Add IntelliJ IDEA CE version 11. The source distribution static binaries of fsnotifier and fsnotifier64 are patched. I'm not sure of the best way to fetch patch both the 32bit and 64bit versions. Only the one that is assumed to be picked by the idea.sh is patched.
Date: Tue, 07 Aug 2012 04:58:41 +0000
Message-ID: <89.patch.f8a2ac554462@nixpkgs.nixlore.dev>
In-Reply-To: <89@nixpkgs.nixlore.dev>
References: <89@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89/commits/f8a2ac5544624ab88e6743717979792f08468a06
X-GitHub-Login: coreyoconnor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/intellij-idea/builder.sh          | 22 +++++++++++++
 .../editors/intellij-idea/default.nix         | 31 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 3 files changed, 55 insertions(+)
 create mode 100755 pkgs/applications/editors/intellij-idea/builder.sh
 create mode 100644 pkgs/applications/editors/intellij-idea/default.nix

diff --git a/pkgs/applications/editors/intellij-idea/builder.sh b/pkgs/applications/editors/intellij-idea/builder.sh
new file mode 100755
index 000000000000..e5d7bb8b8cb2
--- /dev/null
+++ b/pkgs/applications/editors/intellij-idea/builder.sh
@@ -0,0 +1,22 @@
+source $stdenv/setup
+
+export PATH=$ant/bin:$jdk/bin:$PATH
+
+set -e 
+
+tar -jxvf $src
+cd ideaIC-111.69
+
+ant build
+
+mkdir -p $out
+
+tar --strip-components=1 -zxvf out/artifacts/ideaIC-111.SNAPSHOT.tar.gz -C $out
+
+patchelf --set-interpreter "$(cat $NIX_GCC/nix-support/dynamic-linker)" $out/bin/${notifierToPatch}
+
+# Create desktop item.
+mkdir -p $out/share/applications
+cp $out/bin/idea_CE128.png $out/share/applications/
+cp ${desktopItem}/share/applications/* $out/share/applications/
+
diff --git a/pkgs/applications/editors/intellij-idea/default.nix b/pkgs/applications/editors/intellij-idea/default.nix
new file mode 100644
index 000000000000..014a73c39234
--- /dev/null
+++ b/pkgs/applications/editors/intellij-idea/default.nix
@@ -0,0 +1,31 @@
+{ stdenv, fetchurl, patchelf, makeDesktopItem, ant, jdk } :
+
+stdenv.mkDerivation rec {
+    name = "intellij-idea-ce-11";
+    description = "IntelliJ IDEA Community Edition version 11.1.69";
+    
+    src = fetchurl {
+            url = http://download.jetbrains.com/idea/ideaIC-11-src.tar.bz2;
+            sha256 = "0wyq4n8gz473kvxz9n8l16c0chscqvj95k4jdbga9b60n59987vr";
+          };
+    
+    builder = ./builder.sh;
+
+    desktopItem = makeDesktopItem {
+                    name = "IntelliJ-IDEA-CE";
+                    exec = "idea.sh";
+                    icon = "idea_CE128.png";
+                    comment = "IntelliJ IDEA Community Edition";
+                    desktopName = "IntelliJ IDEA CE";
+                    genericName = "IntelliJ IDEA Community Edition";
+                    categories = "Application;Development;";
+                  };
+
+    # TODO(corey): I'm confused on how to provide both the architecture's dynamic linker path.
+    notifierToPatch = if stdenv.system == "x86_64-linux" 
+                        then "fsnotifier64" 
+                        else "fsnotifier";
+
+    inherit ant jdk;
+}
+
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 6dfa3ac87484..780bee2ab349 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7060,6 +7060,8 @@ let
     inherit (pythonPackages) lxml;
   };
 
+  intellij_idea_ce_11 = callPackage ../applications/editors/intellij-idea { };
+
   ion3 = callPackage ../applications/window-managers/ion-3 {
     lua = lua5;
   };
