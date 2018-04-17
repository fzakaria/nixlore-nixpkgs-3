From: "xeji" <xeji@cat3.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bwsyncandshare: init at 11.6.703
Date: Tue, 17 Apr 2018 19:21:34 +0000
Message-ID: <39085.patch.b2ccd21a3f5c@nixpkgs.nixlore.dev>
In-Reply-To: <39085@nixpkgs.nixlore.dev>
References: <39085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39085/commits/b2ccd21a3f5c2834c2a4ebf100e8d60ceb79214f
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/bwsyncandshare/default.nix     | 43 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 45 insertions(+)
 create mode 100644 pkgs/applications/networking/bwsyncandshare/default.nix

diff --git a/pkgs/applications/networking/bwsyncandshare/default.nix b/pkgs/applications/networking/bwsyncandshare/default.nix
new file mode 100644
index 000000000000..f002251f9ad0
--- /dev/null
+++ b/pkgs/applications/networking/bwsyncandshare/default.nix
@@ -0,0 +1,43 @@
+{ stdenv, fetchurl, oraclejre8, ... }:
+
+stdenv.mkDerivation rec {
+  name = "bwSyncAndShare-${version}";
+  version = "11.6.703";
+
+  src = fetchurl {
+    # No version-numbered tarball available, only a "Latest" version.
+    # This will break whenever a new version is published.
+    url = https://download.bwsyncandshare.kit.edu/clients/bwSyncAndShare_Latest_Linux.tar.gz;
+    sha256 = "1yw81l9pv5qkl5l12i7lgma4bvn5jfnj1w1s68pfwzc145zzh8cc";
+  };
+
+  # Upstream package includes a bundled Oracle jre8. We replace this with a dependency
+  # to support multiple platforms. Current version refuses to run with openjdk.
+  buildInputs = [ oraclejre8 ];
+
+  patchPhase = ''
+    substituteInPlace install-files/bwSyncAndShare.desktop --replace "/usr/share/" "$out/share/"
+    substituteInPlace bwSyncAndShare-Client.sh \
+       --replace '$CLIENT_INSTALL/jre/bin/java' "${oraclejre8}/bin/java" \
+       --replace "CLIENT_INSTALL=." "CLIENT_INSTALL=$out/share/bwSyncAndShare"
+  '';
+
+  installPhase = ''
+    mkdir -p $out/bin
+    install -D -m 644 -t $out/share/bwSyncAndShare/ bwSyncAndShare.jar
+    install -D -m 755 -t $out/share/bwSyncAndShare/ bwSyncAndShare-Client.sh
+    ln -s $out/share/bwSyncAndShare/bwSyncAndShare-Client.sh $out/bin/bwSyncAndShare
+    install -D -m 644 -t $out/share/icons/hicolor/128x128/apps/ install-files/bwSyncAndShare.png
+    install -D -m 644 -t $out/share/applications/ install-files/bwSyncAndShare.desktop
+    install -D -m 644 -t $out/ LICENSE README VERSION
+  '';
+
+  meta = with stdenv.lib; {
+    description = "Client for a file sync/share service run by some German state universities.";
+    homepage = https://bwsyncandshare.kit.edu;
+    license = licenses.unfree;
+    platforms = oraclejre8.meta.platforms;
+    maintainers = with maintainers; [ xeji ];
+  };
+
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 95a0b1ca9e33..fa19a593f30b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -14963,6 +14963,8 @@ with pkgs;
 
   bviplus = callPackage ../applications/editors/bviplus { };
 
+  bwsyncandshare = callPackage ../applications/networking/bwsyncandshare { };
+
   calf = callPackage ../applications/audio/calf {
       inherit (gnome2) libglade;
       stdenv = overrideCC stdenv gcc5;
