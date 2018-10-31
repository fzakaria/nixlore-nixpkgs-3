From: "Brian McKenna" <bmckenna@atlassian.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mattercontrol: init at 1.7.5
Date: Wed, 31 Oct 2018 01:02:31 +0000
Message-ID: <49501.patch.4cd31091c7ba@nixpkgs.nixlore.dev>
In-Reply-To: <49501@nixpkgs.nixlore.dev>
References: <49501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49501/commits/4cd31091c7bab8cfa93d7a18d153fe4ea1662284
X-GitHub-Login: puffnfresh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../misc/mattercontrol/default.nix            | 27 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 29 insertions(+)
 create mode 100644 pkgs/applications/misc/mattercontrol/default.nix

diff --git a/pkgs/applications/misc/mattercontrol/default.nix b/pkgs/applications/misc/mattercontrol/default.nix
new file mode 100644
index 000000000000..f8a8e901a4b1
--- /dev/null
+++ b/pkgs/applications/misc/mattercontrol/default.nix
@@ -0,0 +1,27 @@
+{ stdenv, fetchurl, mono, dpkg, makeWrapper, sqlite }:
+
+stdenv.mkDerivation rec {
+  name = "MatterControl-${version}";
+  version = "1.7.5";
+  src = fetchurl {
+    url = "https://mattercontrol.appspot.com/downloads/mattercontrol-linux/release";
+    sha256 = "0jq81a1vh7zc0m5gc7mp2dcha439d56b6mma5kczjzk5k8ilqn8y";
+  };
+  nativeBuildInputs = [ dpkg makeWrapper ];
+  unpackPhase = ''
+    dpkg-deb -x $src ./
+  '';
+  installPhase = ''
+    mv usr $out
+    makeWrapper ${mono}/bin/mono $out/bin/mattercontrol \
+      --add-flags $out/lib/mattercontrol/MatterControl.exe \
+      --prefix LD_LIBRARY_PATH : ${sqlite.out}/lib
+  '';
+  meta = {
+    description = "All-in-one software package that lets you design, slice, organize, and manage your 3D prints";
+    homepage = https://www.matterhackers.com/;
+    license = stdenv.lib.licenses.bsd2;
+    maintainers = [ stdenv.lib.maintainers.puffnfresh ];
+    platforms = stdenv.lib.platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 9cdc4a6841fd..37f4a21e653b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -18950,6 +18950,8 @@ with pkgs;
 
   lightdm-mini-greeter = callPackage ../applications/display-managers/lightdm-mini-greeter { };
 
+  mattercontrol = callPackage ../applications/misc/mattercontrol { };
+
   slic3r = callPackage ../applications/misc/slic3r { };
 
   slic3r-prusa3d = callPackage ../applications/misc/slic3r/prusa3d.nix { };
