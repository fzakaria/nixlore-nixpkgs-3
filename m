From: "Evils" <evils.devils@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] clar-oui: init with clarissa.src
Date: Fri, 27 Sep 2019 15:48:24 +0000
Message-ID: <69660.patch.3ca2ae5d5832@nixpkgs.nixlore.dev>
In-Reply-To: <69660@nixpkgs.nixlore.dev>
References: <69660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69660/commits/3ca2ae5d5832e7a6427f5a6762fd301ea78f2321
X-GitHub-Login: evils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/clarissa/oui.nix | 32 ++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix        |  2 ++
 2 files changed, 34 insertions(+)
 create mode 100644 pkgs/tools/networking/clarissa/oui.nix

diff --git a/pkgs/tools/networking/clarissa/oui.nix b/pkgs/tools/networking/clarissa/oui.nix
new file mode 100644
index 000000000000..06d1baad2aaa
--- /dev/null
+++ b/pkgs/tools/networking/clarissa/oui.nix
@@ -0,0 +1,32 @@
+{ lib, stdenv
+, clarissa
+, wget
+, cacert
+}:
+
+stdenv.mkDerivation rec {
+
+  pname = "clar-oui";
+  version = clarissa.version;
+
+  src = clarissa.src;
+
+  outputHashMode = "recursive";
+  outputHashAlgo = "sha256";
+  outputHash = "07b9gpjknrgyb0a9fr1sr3mkm3cgr566zjd1jz1iyy2fxb5a3ik5";
+
+  nativeBuildInputs = [ wget cacert ];
+
+  makeFlags = [ "DESTDIR=${placeholder "out"}" "PREFIX=" ];
+
+  dontBuild = true;
+  installTargets = [ "clean" "install-oui" ];
+
+  meta = with lib; {
+    description = "Organizationally Unique Identifier (OUI) file for use with the clar utility";
+    homepage = "https://gitlab.com/evils/clarissa";
+    license = licenses.bsd3;
+    platforms = platforms.unix;
+    maintainers = [ maintainers.evils ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 83577e9c1d99..c798666d88e8 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1855,6 +1855,8 @@ with pkgs;
 
   clarissa = callPackage ../tools/networking/clarissa { };
 
+  clar-oui = callPackage ../tools/networking/clarissa/oui.nix { };
+
   fedora-backgrounds = callPackage ../data/misc/fedora-backgrounds { };
 
   coconut = with python3Packages; toPythonApplication coconut;
