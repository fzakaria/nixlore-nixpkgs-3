From: "Ivan Jager" <aij+git@mrph.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] altcoins.aeon: init at 0.9.14.0
Date: Fri, 22 Dec 2017 21:25:17 +0000
Message-ID: <32988.patch.36d01800571f@nixpkgs.nixlore.dev>
In-Reply-To: <32988@nixpkgs.nixlore.dev>
References: <32988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32988/commits/36d01800571fadcc51d7561c9811a159bc282e3b
X-GitHub-Login: aij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/maintainers.nix                         |  1 +
 pkgs/applications/altcoins/aeon/default.nix | 34 +++++++++++++++++++++
 pkgs/applications/altcoins/default.nix      |  2 ++
 3 files changed, 37 insertions(+)
 create mode 100644 pkgs/applications/altcoins/aeon/default.nix

diff --git a/lib/maintainers.nix b/lib/maintainers.nix
index eac6a7059ad8..d584645a72c9 100644
--- a/lib/maintainers.nix
+++ b/lib/maintainers.nix
@@ -28,6 +28,7 @@
   afranchuk = "Alex Franchuk <alex.franchuk@gmail.com>";
   aherrmann = "Andreas Herrmann <andreash87@gmx.ch>";
   ahmedtd = "Taahir Ahmed <ahmed.taahir@gmail.com>";
+  aij = "Ivan Jager <aij+git@mrph.org>";
   ak = "Alexander Kjeldaas <ak@formalprivacy.com>";
   akaWolf = "Artjom Vejsel <akawolf0@gmail.com>";
   akc = "Anders Claesson <akc@akc.is>";
diff --git a/pkgs/applications/altcoins/aeon/default.nix b/pkgs/applications/altcoins/aeon/default.nix
new file mode 100644
index 000000000000..cfbb1f24b198
--- /dev/null
+++ b/pkgs/applications/altcoins/aeon/default.nix
@@ -0,0 +1,34 @@
+{ stdenv, fetchFromGitHub, cmake, boost, miniupnpc, openssl, pkgconfig, unbound }:
+
+let
+  version = "0.9.14.0";
+in
+stdenv.mkDerivation {
+  name = "aeon-${version}";
+
+  src = fetchFromGitHub {
+    owner = "aeonix";
+    repo = "aeon";
+    rev = "v${version}";
+    sha256 = "0pl9nfhihj0wsdgvvpv5f14k4m2ikk8s3xw6nd8ymbnpxfzyxynr";
+  };
+
+  nativeBuildInputs = [ cmake pkgconfig ];
+
+  buildInputs = [ boost miniupnpc openssl unbound ];
+
+  installPhase = ''
+    install -D src/aeond "$out/bin/aeond"
+    install src/simpleminer "$out/bin/aeon-simpleminer"
+    install src/simplewallet "$out/bin/aeon-simplewallet"
+    install src/connectivity_tool "$out/bin/aeon-connectivity-tool"
+  '';
+
+  meta = with stdenv.lib; {
+    description = "Private, secure, untraceable currency";
+    homepage = http://www.aeon.cash/;
+    license = licenses.bsd3;
+    maintainers = [ maintainers.aij ];
+    platforms = [ "x86_64-linux" ];
+  };
+}
diff --git a/pkgs/applications/altcoins/default.nix b/pkgs/applications/altcoins/default.nix
index 0e5ffab01f44..21c6b1341149 100644
--- a/pkgs/applications/altcoins/default.nix
+++ b/pkgs/applications/altcoins/default.nix
@@ -2,6 +2,8 @@
 
 rec {
 
+  aeon = callPackage ./aeon { };
+
   bitcoin  = libsForQt5.callPackage ./bitcoin.nix { miniupnpc = miniupnpc_2; withGui = true; };
   bitcoind = callPackage ./bitcoin.nix { miniupnpc = miniupnpc_2; withGui = false; };
 
