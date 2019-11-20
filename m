From: "Ben Lovell" <ben.j.lovell@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] session-manager-plugin: init at 1.1.50.0
Date: Wed, 20 Nov 2019 17:52:00 +0000
Message-ID: <73825.patch.2ec349904dc1@nixpkgs.nixlore.dev>
In-Reply-To: <73825@nixpkgs.nixlore.dev>
References: <73825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73825/commits/2ec349904dc10919a6514b7f9ffc388bc35ee538
X-GitHub-Login: socksy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix               |  6 ++++
 .../aws-session-manager-plugin/default.nix    | 34 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 3 files changed, 42 insertions(+)
 create mode 100644 pkgs/development/tools/aws-session-manager-plugin/default.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index bb7bc8bd8271..fb3233a4e5e4 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -6276,6 +6276,12 @@
     githubId = 1437166;
     name = "Xia Bin";
   };
+  socksy = {
+    email = "ben@lovell.io";
+    github = "socksy";
+    githubId = 511549;
+    name = "Ben Lovell";
+  };
   solson = {
     email = "scott@solson.me";
     github = "solson";
diff --git a/pkgs/development/tools/aws-session-manager-plugin/default.nix b/pkgs/development/tools/aws-session-manager-plugin/default.nix
new file mode 100644
index 000000000000..2129248f172b
--- /dev/null
+++ b/pkgs/development/tools/aws-session-manager-plugin/default.nix
@@ -0,0 +1,34 @@
+{ stdenv, fetchurl, dpkg }:
+stdenv.mkDerivation rec {
+  name = "session-manager-plugin";
+  version = "1.1.50.0";
+  src = fetchurl {
+    url = "https://s3.amazonaws.com/session-manager-downloads/plugin/${version}/ubuntu_64bit/session-manager-plugin.deb";
+    sha256 = "073kch3x9k4zwd01k80q8pyv4rc4s17x9pv4z2hsqdsh2wznnacc";
+  };
+
+  nativeBuildInputs = [ dpkg ];
+  sourceRoot = ".";
+  unpackCmd = "dpkg-deb -x $src .";
+
+  dontConfigure = true;
+  dontBuild = true;
+
+  installPhase = ''
+      mkdir -p $out/bin
+      cp -R usr/local/sessionmanagerplugin/bin $out/
+  '';
+  preFixup = ''
+      patchelf \
+        --set-interpreter "$(cat $NIX_CC/nix-support/dynamic-linker)" \
+        $out/bin/session-manager-plugin
+  '';
+
+  meta = with stdenv.lib; {
+    homepage = "https://docs.aws.amazon.com/systems-manager/latest/userguide/session-manager-working-with-install-plugin.html";
+    description = "The AWS CLI session manager plugin";
+    license = licenses.unfree;
+    platforms = platforms.linux;
+    maintainers = with maintainers; [ socksy ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index fa353be07e8a..f233474bf4f3 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2903,6 +2903,8 @@ in
 
   mcrcon = callPackage ../tools/networking/mcrcon {};
 
+  session-manager-plugin = callPackage ../development/tools/aws-session-manager-plugin {};
+
   s-tar = callPackage ../tools/archivers/s-tar {};
 
   sonota = callPackage ../tools/misc/sonota { };
