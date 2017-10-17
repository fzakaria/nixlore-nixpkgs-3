From: =?utf-8?q?Nicol=C3=B2_Balzarotti?= <anothersms@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xmr-stak-cpu: init at 1.3.0
Date: Tue, 17 Oct 2017 12:49:07 +0000
Message-ID: <30511.patch.1988e39fa117@nixpkgs.nixlore.dev>
In-Reply-To: <30511@nixpkgs.nixlore.dev>
References: <30511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30511/commits/1988e39fa11707b5ccae198bc063780cb983fcae
X-GitHub-Login: nico202
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/altcoins/default.nix      |  2 ++
 pkgs/applications/altcoins/xmr-stak-cpu.nix | 36 +++++++++++++++++++++
 pkgs/top-level/all-packages.nix             |  1 +
 3 files changed, 39 insertions(+)
 create mode 100644 pkgs/applications/altcoins/xmr-stak-cpu.nix

diff --git a/pkgs/applications/altcoins/default.nix b/pkgs/applications/altcoins/default.nix
index 0264ce397762..b41892cbecee 100644
--- a/pkgs/applications/altcoins/default.nix
+++ b/pkgs/applications/altcoins/default.nix
@@ -56,6 +56,8 @@ rec {
 
   stellar-core = callPackage ./stellar-core.nix { };
 
+  xmr-stak-cpu = callPackage ./xmr-stak-cpu.nix { donationLevel = "2.0"; };
+
   zcash = callPackage ./zcash {
     withGui = false;
     openssl = openssl_1_1_0;
diff --git a/pkgs/applications/altcoins/xmr-stak-cpu.nix b/pkgs/applications/altcoins/xmr-stak-cpu.nix
new file mode 100644
index 000000000000..d0af5adf2261
--- /dev/null
+++ b/pkgs/applications/altcoins/xmr-stak-cpu.nix
@@ -0,0 +1,36 @@
+{ stdenv, fetchFromGitHub, cmake,
+libmicrohttpd,
+openssl,
+hwloc,
+donationLevel
+}:
+
+with stdenv.lib;
+
+stdenv.mkDerivation rec {
+  name = "xmr-stak-cpu-${version}";
+  version = "1.3.0";
+
+  buildInputs = [ cmake libmicrohttpd openssl hwloc ];
+
+  preConfigure = ''sed -i "s|fDevDonationLevel = 2.0|fDevDonationLevel = ${donationLevel}|" donate-level.h'';
+
+  postInstall = ''
+      mkdir $out/etc
+      mv $out/bin/config.txt $out/etc/xmr-stak-cpu.config.txt
+  '';
+
+  src = fetchFromGitHub {
+    owner = "fireice-uk";
+    repo = "xmr-stak-cpu";
+    rev = "v${version}-1.5.0";
+    sha256 = "1i12zdzkvmnmx2r40hp71vr019ws7s1gkabwj4my27z6hinw6f8b";
+  };
+
+  meta = {
+    description = "Universal Stratum pool miner (CPU version)";
+    homepage = https://github.com/fireice-uk/xmr-stak-cpu;
+    maintainers = [stdenv.lib.maintainers.nico202];
+    license = stdenv.lib.licenses.gpl3;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 6057489c5657..34f3114ce921 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -13712,6 +13712,7 @@ with pkgs;
   ethabi = self.altcoins.ethabi;
   ethrun = self.altcoins.ethrun;
   seth = self.altcoins.seth;
+  xmr-stak-cpu = self.altcoins.xmr-stak-cpu;
   dapp = self.altcoins.dapp;
   hevm = self.altcoins.hevm;
 
