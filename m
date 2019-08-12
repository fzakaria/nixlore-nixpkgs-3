From: "Justin Lovinger" <git@justinlovinger.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/30] seadrive-daemon: init at 1.0.0
Date: Mon, 12 Aug 2019 20:14:21 +0000
Message-ID: <66540.patch.6ca7176bf441@nixpkgs.nixlore.dev>
In-Reply-To: <66540@nixpkgs.nixlore.dev>
References: <66540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66540/commits/6ca7176bf441123d7c4890024196fc29cba87a49
X-GitHub-Login: justinlovinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/seadrive-daemon/default.nix    | 57 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 59 insertions(+)
 create mode 100644 pkgs/applications/networking/seadrive-daemon/default.nix

diff --git a/pkgs/applications/networking/seadrive-daemon/default.nix b/pkgs/applications/networking/seadrive-daemon/default.nix
new file mode 100644
index 000000000000..6c30f9a1bd02
--- /dev/null
+++ b/pkgs/applications/networking/seadrive-daemon/default.nix
@@ -0,0 +1,57 @@
+{ autoPatchelfHook
+, callPackage
+, dpkg
+, fetchurl
+, lib
+, stdenv
+# Package dependencies
+, curl
+, fuse
+, libsearpc
+, sqlite
+}:
+
+let
+  # Grab libevent-2.0 from old nixpkgs
+  # seadrive specifically looks for libevent-2.0 and fails with libevent-2.1
+  libevent-2_0-src = fetchurl {
+    url = "https://github.com/NixOS/nixpkgs/raw/3be19de8e4eba036d1c6ae81295beee1871a7fef~1/pkgs/development/libraries/libevent/default.nix";
+    sha256 = "07x7i3bsm8xngap2baivbza0fnj3jalmfq57avymzfyqy17sb2j4";
+  };
+  libevent-2_0 = callPackage libevent-2_0-src {};
+in stdenv.mkDerivation rec {
+  version = "1.0.0";
+  pname = "seadrive-daemon";
+  name = "${pname}-${version}";
+
+  src = fetchurl {
+    url = "https://deb.seadrive.org/jessie/pool/main/s/${pname}/${pname}_${version}_amd64.deb";
+    sha256 = "09nbgcgqzxdb4f1c6dw8azvhpcap88frc64da0d49f7lrikgd49l";
+  };
+
+  unpackCmd = "${dpkg}/bin/dpkg-deb -x $curSrc .";
+
+  nativeBuildInputs = [
+    autoPatchelfHook
+  ];
+
+  buildInputs = [
+    curl
+    fuse
+    libevent-2_0
+    libsearpc
+    sqlite
+  ];
+
+  installPhase = ''
+    mkdir --parent $out
+    mv * $out/
+  '';
+
+  meta = {
+    homepage = "https://www.seafile.com/en/home/";
+    description = "The SeaDrive client enables you to access files on the Seafile server without syncing to local disk. It works like a network drive.";
+    platforms = [ "x86_64-linux" ];
+    license = stdenv.lib.licenses.unfree;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 77563721c587..9f97ad6c0768 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -20275,6 +20275,8 @@ in
 
   scribusUnstable = libsForQt5.callPackage ../applications/office/scribus/unstable.nix { };
 
+  seadrive-daemon = callPackage ../applications/networking/seadrive-daemon { };
+  
   seafile-client = libsForQt5.callPackage ../applications/networking/seafile-client { };
 
   seeks = callPackage ../tools/networking/p2p/seeks {
