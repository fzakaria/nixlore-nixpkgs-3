From: "Aaron Andersen" <aaron@fosslib.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] fresh-rss: init at 1.15.3
Date: Thu, 09 Jan 2020 02:44:36 +0000
Message-ID: <77354.patch.9af8085afac6@nixpkgs.nixlore.dev>
In-Reply-To: <77354@nixpkgs.nixlore.dev>
References: <77354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77354/commits/9af8085afac6d7f43c144213f228f54cdbb41edb
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/web-apps/fresh-rss/default.nix | 37 +++++++++++++++++++++
 pkgs/top-level/all-packages.nix             |  2 ++
 2 files changed, 39 insertions(+)
 create mode 100644 pkgs/servers/web-apps/fresh-rss/default.nix

diff --git a/pkgs/servers/web-apps/fresh-rss/default.nix b/pkgs/servers/web-apps/fresh-rss/default.nix
new file mode 100644
index 000000000000..f1ab3e19b1a0
--- /dev/null
+++ b/pkgs/servers/web-apps/fresh-rss/default.nix
@@ -0,0 +1,37 @@
+{ stdenv, fetchFromGitHub, writeText }:
+
+stdenv.mkDerivation rec {
+  pname = "fresh-rss";
+  version = "1.15.3";
+
+  src = fetchFromGitHub {
+    owner = "FreshRSS";
+    repo = "FreshRSS";
+    rev = version;
+    sha256 = "0xnflvqhifk0icqqclv4qbs43x77syi3szha5mzqxf2fxyzrs358";
+  };
+
+  phpConfig = writeText "constants.local.php" ''
+  <?php
+    safe_define('DATA_PATH', '/var/lib/fresh-rss');
+  ?>
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/share/fresh-rss
+    cp -r . $out/share/fresh-rss
+    cp ${phpConfig} $out/share/fresh-rss/constants.local.php
+
+    runHook postInstall
+  '';
+
+  meta = with stdenv.lib; {
+    description = "A free, self-hostable aggregator... probably the best!";
+    license = licenses.agpl3;
+    homepage = "https://freshrss.org/";
+
+    platforms = platforms.all;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 157e6fb06f86..6ba630cc299b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -15159,6 +15159,8 @@ in
     inherit (darwin.apple_sdk.frameworks) SystemConfiguration;
   };
 
+  fresh-rss = callPackage ../servers/web-apps/fresh-rss { };
+
   fusionInventory = callPackage ../servers/monitoring/fusion-inventory { };
 
   gatling = callPackage ../servers/http/gatling { };
