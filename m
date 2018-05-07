From: "Vincent Ambo" <tazjin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] bluemix-cli: init at 0.6.6
Date: Mon, 07 May 2018 22:09:27 +0000
Message-ID: <40147.patch.e49fc32fd245@nixpkgs.nixlore.dev>
In-Reply-To: <40147@nixpkgs.nixlore.dev>
References: <40147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40147/commits/e49fc32fd24556a3b3351eaf64002490525f38fe
X-GitHub-Login: tazjin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds the (non-free, binary) IBM Bluemix CLI which is required to
administrate IBM Bluemix services.
---
 pkgs/tools/admin/bluemix-cli/default.nix | 28 ++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix          |  2 ++
 2 files changed, 30 insertions(+)
 create mode 100644 pkgs/tools/admin/bluemix-cli/default.nix

diff --git a/pkgs/tools/admin/bluemix-cli/default.nix b/pkgs/tools/admin/bluemix-cli/default.nix
new file mode 100644
index 000000000000..4ddbd7f6b4d1
--- /dev/null
+++ b/pkgs/tools/admin/bluemix-cli/default.nix
@@ -0,0 +1,28 @@
+{ lib, stdenv, fetchzip }:
+
+stdenv.mkDerivation rec {
+  name = "bluemix-cli-${version}";
+  version = "0.6.6";
+
+  src = fetchzip {
+    url    = "https://clis.ng.bluemix.net/download/bluemix-cli/${version}/linux64";
+    sha256 = "1h3zh8x9681y2ag1wqp003kxlkf1qjnihh3h98wrbmr7f35rmp1x";
+  };
+
+  installPhase = ''
+    mkdir -p $out/bin
+    cp bin/bluemix $out/bin
+    cp bin/bluemix-analytics $out/bin
+    cp bin/cfcli/cf $out/bin
+    chmod 0755 $out/bin/*
+  '';
+
+  meta = with lib; {
+    description  = "Administration CLI for IBM BlueMix";
+    homepage     = "https://console.bluemix.net/docs/cli/index.html";
+    downloadPage = "https://console.bluemix.net/docs/cli/reference/bluemix_cli/download_cli.html#download_install";
+    license      = licenses.unfree;
+    maintainers  = maintainers.tazjin;
+    platforms    = platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 3d0b125b8a23..ccf2cc894707 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -831,6 +831,8 @@ with pkgs;
 
   blink = callPackage ../applications/networking/instant-messengers/blink { };
 
+  bluemix-cli = callPackage ../tools/admin/bluemix-cli { };
+
   libqmatrixclient = libsForQt5.callPackage ../development/libraries/libqmatrixclient { };
 
   quaternion = libsForQt5.callPackage ../applications/networking/instant-messengers/quaternion { };
