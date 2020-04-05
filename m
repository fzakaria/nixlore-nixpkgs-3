From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/50] gnuradio.plugins.osmosdr: use appropriate src for gnuradio version
Date: Sun, 05 Apr 2020 21:49:07 +0000
Message-ID: <84401.patch.0970875d8ef1@nixpkgs.nixlore.dev>
In-Reply-To: <84401@nixpkgs.nixlore.dev>
References: <84401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84401/commits/0970875d8ef12eacd055138d29f38eadc797088b
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/radio/gnuradio/3.7.nix            |  3 +++
 .../applications/radio/gnuradio/plugins/osmosdr.nix | 13 +++++++++++--
 2 files changed, 14 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/radio/gnuradio/3.7.nix b/pkgs/applications/radio/gnuradio/3.7.nix
index 5945907afcf2..c130354ca17c 100644
--- a/pkgs/applications/radio/gnuradio/3.7.nix
+++ b/pkgs/applications/radio/gnuradio/3.7.nix
@@ -87,6 +87,9 @@ stdenv.mkDerivation rec {
   passthru = {
     inherit pythonEnvInputs;
     inherit pythonEnv;
+    # not sure if this is the best name for this property - but it's here to
+    # signal plugins that they are compiling against 3.7
+    branch = "3.7";
   };
 
 
diff --git a/pkgs/applications/radio/gnuradio/plugins/osmosdr.nix b/pkgs/applications/radio/gnuradio/plugins/osmosdr.nix
index b38fe074ad2c..c0b904bf2783 100644
--- a/pkgs/applications/radio/gnuradio/plugins/osmosdr.nix
+++ b/pkgs/applications/radio/gnuradio/plugins/osmosdr.nix
@@ -18,14 +18,23 @@
 
 assert pythonSupport -> python != null && swig != null;
 
+let
+  version = if gnuradio.branch == "3.7" then "0.1.5" else "0.2.0";
+  src_hash = if gnuradio.branch == "3.7" then
+   "0bf9bnc1c3c4yqqqgmg3nhygj6rcfmyk6pybi27f7461d2cw1drv"
+  else # if gnuradio.branch == "3.8" then
+   "1rdx7fa0xiq0qmgrrbby7z1bblmqhl9qh9jqpsznzxkx91f17ypd"
+  ;
+in
+
 stdenv.mkDerivation rec {
   pname = "gr-osmosdr";
-  version = "0.1.5";
+  inherit version;
 
   src = fetchgit {
     url = "git://git.osmocom.org/gr-osmosdr";
     rev = "v${version}";
-    sha256 = "0bf9bnc1c3c4yqqqgmg3nhygj6rcfmyk6pybi27f7461d2cw1drv";
+    sha256 = src_hash;
   };
 
   nativeBuildInputs = [
