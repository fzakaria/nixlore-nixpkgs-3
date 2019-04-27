From: "Jim Fowler" <fowler@math.osu.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] glulxe: init at 0.5.4
Date: Sat, 27 Apr 2019 02:40:40 +0000
Message-ID: <60302.patch.2654525c0fa7@nixpkgs.nixlore.dev>
In-Reply-To: <60302@nixpkgs.nixlore.dev>
References: <60302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60302/commits/2654525c0fa7eb50dec9ab6b1a84697bfe3bb7cd
X-GitHub-Login: kisonecat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/glulxe/default.nix   | 43 +++++++++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix |  2 ++
 2 files changed, 45 insertions(+)
 create mode 100644 pkgs/games/glulxe/default.nix

diff --git a/pkgs/games/glulxe/default.nix b/pkgs/games/glulxe/default.nix
new file mode 100644
index 000000000000..a12f546e379e
--- /dev/null
+++ b/pkgs/games/glulxe/default.nix
@@ -0,0 +1,43 @@
+{ stdenv, fetchurl, ncurses }:
+
+stdenv.mkDerivation rec {
+  pname = "glulxe";
+  version = "0.5.4";
+
+  buildInputs = [ ncurses ]; 
+
+  srcs = [
+    (fetchurl {
+      url = "https://eblong.com/zarf/glulx/glulxe-054.tar.gz";
+      sha256 = "0vipydg6ra90yf9b3ipgppwxyb2xdhcxwvirgjy0v20wlf56zhhz";
+    })
+    (fetchurl {
+      url = "https://eblong.com/zarf/glk/glkterm-104.tar.gz";
+      sha256 = "0zlj9nlnkdlvgbiliczinirqygiq8ikg5hzh5vgcmnpg9pvnwga7";
+    })
+  ];
+
+  sourceRoot = "glulxe";
+
+  configurePhase = ''
+  substituteInPlace Makefile \
+    --replace "#GLKINCLUDEDIR = ../glkterm" "GLKINCLUDEDIR = ../glkterm" \
+    --replace "#GLKLIBDIR = ../glkterm" "GLKLIBDIR = ../glkterm" \
+    --replace "#GLKMAKEFILE = Make.glkterm" "GLKMAKEFILE = Make.glkterm"
+
+    cd ../glkterm
+    make
+    cd ../glulxe
+  '';
+
+  installPhase = ''
+    install -Dm755 glulxe $out/bin/glulxe
+  '';
+
+  meta = with stdenv.lib; {
+    description = "Interpreter for a 32-bit portable virtual machine intended for playing interactive fiction, relieving some of the restrictions in the venerable Z-machine format";
+    license = licenses.mit;
+    maintainers = with maintainers; [ kisonecat ];
+    homepage = http://eblong.com/zarf/glulx/;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 451219c3c35c..26fb56135192 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3102,6 +3102,8 @@ in
 
   gitea = callPackage ../applications/version-management/gitea { };
 
+  glulxe = callPackage ../games/glulxe { };
+    
   glusterfs = callPackage ../tools/filesystems/glusterfs { };
 
   glmark2 = callPackage ../tools/graphics/glmark2 { };
