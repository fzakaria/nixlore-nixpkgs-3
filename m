From: "David Craven" <david@craven.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] geth: init at 1.3.3
Date: Sun, 21 Feb 2016 18:35:30 +0000
Message-ID: <13246.patch.b132d39a5f94@nixpkgs.nixlore.dev>
In-Reply-To: <13246@nixpkgs.nixlore.dev>
References: <13246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13246/commits/b132d39a5f94fd2ae922acd91c07c32126b21e4c
X-GitHub-Login: dvc94ch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/maintainers.nix                           |  1 +
 .../altcoins/ethereum/default.nix             |  7 +++++
 pkgs/applications/altcoins/ethereum/geth.nix  | 26 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  3 +++
 4 files changed, 37 insertions(+)
 create mode 100644 pkgs/applications/altcoins/ethereum/default.nix
 create mode 100644 pkgs/applications/altcoins/ethereum/geth.nix

diff --git a/lib/maintainers.nix b/lib/maintainers.nix
index 39d91df04987..eca3b5591876 100644
--- a/lib/maintainers.nix
+++ b/lib/maintainers.nix
@@ -91,6 +91,7 @@
   dmalikov = "Dmitry Malikov <malikov.d.y@gmail.com>";
   dochang = "Desmond O. Chang <dochang@gmail.com>";
   doublec = "Chris Double <chris.double@double.co.nz>";
+  dvc = "David Craven <david@craven.ch>";
   ebzzry = "Rommel Martinez <ebzzry@gmail.com>";
   ederoyd46 = "Matthew Brown <matt@ederoyd.co.uk>";
   eduarrrd = "Eduard Bachmakov <e.bachmakov@gmail.com>";
diff --git a/pkgs/applications/altcoins/ethereum/default.nix b/pkgs/applications/altcoins/ethereum/default.nix
new file mode 100644
index 000000000000..650e39d80d87
--- /dev/null
+++ b/pkgs/applications/altcoins/ethereum/default.nix
@@ -0,0 +1,7 @@
+{ callPackage }:
+
+rec {
+
+  geth = callPackage ./geth.nix {};
+
+}
diff --git a/pkgs/applications/altcoins/ethereum/geth.nix b/pkgs/applications/altcoins/ethereum/geth.nix
new file mode 100644
index 000000000000..dcb6f948ee69
--- /dev/null
+++ b/pkgs/applications/altcoins/ethereum/geth.nix
@@ -0,0 +1,26 @@
+{ stdenv, fetchFromGitHub, go, gmp, leveldb }:
+
+stdenv.mkDerivation rec {
+  name = "geth-${version}";
+  version = "1.3.3";
+  buildInputs = [go gmp];
+
+  src = fetchFromGitHub {
+    owner = "ethereum";
+    repo = "go-ethereum";
+    rev = "8938768f75c6a3c5a0bfb8ae0fed43b7d9fb7e7a";
+    sha256 = "07dx19dg5w3qg11z860v74qkbmm9i1zb42az7xhkh763gq62lj0a";
+  };
+
+  installPhase = ''
+    mkdir -p "$out"
+    cp -r build/bin "$out/bin"
+  '';
+
+  meta = with stdenv.lib; {
+    description = "Ethereum blockchain client";
+    homepage = "https://ethereum.org/";
+    maintainers = with maintainers; [ dvc ];
+    license = licenses.gpl3;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 2e016152a5c1..fa0051f4e96f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -11369,6 +11369,9 @@ let
   bitcoin = altcoins.bitcoin;
   bitcoin-xt = altcoins.bitcoin-xt;
 
+  ethereum = recurseIntoAttrs ( callPackage ../applications/altcoins/ethereum {} );
+  geth = ethereum.geth;
+
   aumix = callPackage ../applications/audio/aumix {
     gtkGUI = false;
   };
