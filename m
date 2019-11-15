From: "Joe Dupuis" <joe.dupuis@xylio.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] xerox6280: init at 1.0-1 Add xerox 6280 (DN/DT/N) printers ppd files.
Date: Fri, 15 Nov 2019 17:31:11 +0000
Message-ID: <73465.patch.4ca73ab2588b@nixpkgs.nixlore.dev>
In-Reply-To: <73465@nixpkgs.nixlore.dev>
References: <73465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73465/commits/4ca73ab2588b0981b86465a061cf1863bd208e9a
X-GitHub-Login: JoeDupuis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/cups/drivers/xerox6280/default.nix | 34 ++++++++++++++++++++
 pkgs/top-level/all-packages.nix              |  2 ++
 2 files changed, 36 insertions(+)
 create mode 100644 pkgs/misc/cups/drivers/xerox6280/default.nix

diff --git a/pkgs/misc/cups/drivers/xerox6280/default.nix b/pkgs/misc/cups/drivers/xerox6280/default.nix
new file mode 100644
index 000000000000..4f857166e2cd
--- /dev/null
+++ b/pkgs/misc/cups/drivers/xerox6280/default.nix
@@ -0,0 +1,34 @@
+{ stdenv, rpm, cpio} :
+stdenv.mkDerivation {
+  pname = "Xerox-Phaser-6280";
+  version = "1.0.0.0";
+
+  buildInputs = [rpm cpio];
+
+  src = fetchTarball {
+    url = "http://download.support.xerox.com/pub/drivers/6280/drivers/linux/en/6280_Linux.tar";
+    sha256 = "1xkawpj697bv82rd1f31nfs5bfq58jsgni5zq1cvqnn7layifv24";
+  };
+
+  postUnpack = ''
+    (
+    cd source
+    rpm2cpio English/Xerox-Phaser-6280-1.0-1.noarch.rpm | cpio -idmv
+    )
+  '';
+
+  installPhase = ''
+    mkdir -p $out
+    mv usr/share $out/
+  '';
+
+
+  meta = with stdenv.lib; {
+    homepage = https://www.xerox.com/;
+    description = "Print drivers for Xerox Phaser 6280 (DN/DT/N)";
+    license = licenses.unfreeRedistributable;
+    platforms = platforms.linux;
+    downloadPage = "https://www.support.xerox.com/support/phaser-6280/downloads/enus.html?operatingSystem=linux&fileLanguage=en";
+    maintainers = [ maintainers.twistedjoe ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 0210a42d003c..5ea2c3697282 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -25224,6 +25224,8 @@ in
 
   xcftools = callPackage ../tools/graphics/xcftools { };
 
+  xerox6280 = callPackage ../misc/cups/drivers/xerox6280 { };
+
   xhyve = callPackage ../applications/virtualization/xhyve {
     inherit (darwin.apple_sdk.frameworks) Hypervisor vmnet;
     inherit (darwin.apple_sdk.libs) xpc;
