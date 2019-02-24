From: "Tadeo Kondrak" <me@tadeo.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] btpd: init at 0.16
Date: Sun, 24 Feb 2019 06:54:18 +0000
Message-ID: <56279.patch.14d6278f7029@nixpkgs.nixlore.dev>
In-Reply-To: <56279@nixpkgs.nixlore.dev>
References: <56279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56279/commits/14d6278f70297450f36a8ec95be847ddad55f087
X-GitHub-Login: tadeokondrak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/p2p/btpd/default.nix           | 40 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 42 insertions(+)
 create mode 100644 pkgs/applications/networking/p2p/btpd/default.nix

diff --git a/pkgs/applications/networking/p2p/btpd/default.nix b/pkgs/applications/networking/p2p/btpd/default.nix
new file mode 100644
index 000000000000..1b38cfaaddb6
--- /dev/null
+++ b/pkgs/applications/networking/p2p/btpd/default.nix
@@ -0,0 +1,40 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, autoreconfHook
+, openssl
+}:
+
+stdenv.mkDerivation rec {
+  pname = "btpd";
+  version = "0.16";
+
+  src = fetchFromGitHub {
+    owner = "btpd";
+    repo = pname;
+    rev = "v${version}";
+    sha256 = "0r8jml306jjfr0cpmgjv78kjln0pq899vj1v3pgnys2j6i3wq9s0";
+  };
+
+  nativeBuildInputs = [
+    autoreconfHook
+  ];
+
+  buildInputs = [
+    openssl
+  ];
+
+  meta = with lib; {
+    description = "BitTorrent Protocol Daemon";
+    longDescription = ''
+      btpd is a utility for sharing files over the BitTorrent network protocol.
+      It runs in daemon mode, thus needing no controlling terminal or GUI.
+      Instead, the daemon is controlled by btcli, its command line utility, or
+      other programs capable of sending commands and queries on the control socket.
+    '';
+    homepage = "https://github.com/btpd/btpd";
+    license = licenses.bsd3;
+    maintainers = with maintainers; [ tadeokondrak ];
+    platforms = platforms.all;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index cc5c9fff4816..6df9e0aae04e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -21286,6 +21286,8 @@ in
 
   breezy = with python3Packages; toPythonApplication breezy;
 
+  btpd = callPackage ../applications/networking/p2p/btpd { };
+
   notmuch-bower = callPackage ../applications/networking/mailreaders/notmuch-bower { };
 
   brig = callPackage ../applications/networking/brig { };
