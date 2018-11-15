From: "William Casarin" <jb55@jb55.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] spruned: init at 0.0.4b4
Date: Thu, 15 Nov 2018 02:42:05 +0000
Message-ID: <50382.patch.e34041c3b766@nixpkgs.nixlore.dev>
In-Reply-To: <50382@nixpkgs.nixlore.dev>
References: <50382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50382/commits/e34041c3b766cda2f0489ee7a7c6900c4ab256b9
X-GitHub-Login: jb55
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

spruned is a lightweight Bitcoin pseudonode designed to fetch any block or
transaction.

Signed-off-by: William Casarin <jb55@jb55.com>
---
 pkgs/applications/altcoins/default.nix        |  1 +
 .../applications/altcoins/spruned/default.nix | 53 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  1 +
 3 files changed, 55 insertions(+)
 create mode 100644 pkgs/applications/altcoins/spruned/default.nix

diff --git a/pkgs/applications/altcoins/default.nix b/pkgs/applications/altcoins/default.nix
index 15c768597eb2..85dd5803f6bb 100644
--- a/pkgs/applications/altcoins/default.nix
+++ b/pkgs/applications/altcoins/default.nix
@@ -7,6 +7,7 @@ rec {
   bitcoin  = libsForQt5.callPackage ./bitcoin.nix { miniupnpc = miniupnpc_2; withGui = true; };
   bitcoind = callPackage ./bitcoin.nix { miniupnpc = miniupnpc_2; withGui = false; };
   clightning = callPackage ./clightning.nix { };
+  spruned = callPackage ./spruned { };
 
   bitcoin-abc  = libsForQt5.callPackage ./bitcoin-abc.nix { boost = boost165; withGui = true; };
   bitcoind-abc = callPackage ./bitcoin-abc.nix { boost = boost165; withGui = false; };
diff --git a/pkgs/applications/altcoins/spruned/default.nix b/pkgs/applications/altcoins/spruned/default.nix
new file mode 100644
index 000000000000..b8e0339e6aaf
--- /dev/null
+++ b/pkgs/applications/altcoins/spruned/default.nix
@@ -0,0 +1,53 @@
+{ stdenv, python3 }:
+
+let
+  pythonPackages = python3.pkgs;
+in
+with stdenv.lib;
+pythonPackages.buildPythonApplication rec {
+  pname = "spruned";
+  version = "0.0.4b4";
+
+  src = pythonPackages.fetchPypi {
+    inherit pname version;
+    sha256 = "b156ad410ae71651aafb4ffc639ad491614622a53b3cb8211fd49e2579642f18";
+  };
+
+  disabled = ! pythonPackages.pythonAtLeast "3.5";
+
+  propagatedBuildInputs =
+    with pythonPackages; [
+      async-timeout
+      jsonrpcserver
+      sqlalchemy
+      plyvel
+      daemonize
+      aiohttp
+      pycoin
+    ];
+
+  patchPhase = ''
+    sed -i 's,import spruned,,;s,spruned.__version__,"${version}",' setup.py
+
+    substituteInPlace spruned/application/tools.py \
+      --replace "subprocess.call(['ping" "subprocess.call(['/run/wrappers/bin/ping"
+
+    substituteInPlace requirements.txt \
+      --replace 'sqlalchemy==1.2.6' 'sqlalchemy==1.2.*' \
+      --replace 'aiohttp==3.0.0b0' aiohttp \
+      --replace 'daemonize==2.4.7' daemonize \
+      --replace 'async-timeout==2.0.1' async-timeout \
+      --replace 'jsonrpcserver==3.5.3' jsonrpcserver \
+      --replace 'plyvel==0.9.0' plyvel
+  '';
+
+  doCheck = false;
+
+  meta = {
+    description = "A Bitcoin lightweight pseudonode with RPC that can fetch any block or transaction";
+    homepage = https://github.com/gdassori/spruned;
+    maintainers = with maintainers; [ jb55 ];
+    license = licenses.mit;
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ef266154c076..523a83c2b945 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -15819,6 +15819,7 @@ with pkgs;
 
   bitcoin = altcoins.bitcoin;
   clightning = altcoins.clightning;
+  spruned = altcoins.spruned;
 
   bitcoin-xt = altcoins.bitcoin-xt;
   cryptop = altcoins.cryptop;
