From: "Will Dietz" <w@wdtz.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qjournalctl: init at 2018-11-25
Date: Thu, 14 Feb 2019 13:08:39 +0000
Message-ID: <55762.patch.fc7a0a2715fc@nixpkgs.nixlore.dev>
In-Reply-To: <55762@nixpkgs.nixlore.dev>
References: <55762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55762/commits/fc7a0a2715fc3dcf3d004756625b997ae931fa8f
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../applications/misc/qjournalctl/default.nix | 28 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 30 insertions(+)
 create mode 100644 pkgs/applications/misc/qjournalctl/default.nix

diff --git a/pkgs/applications/misc/qjournalctl/default.nix b/pkgs/applications/misc/qjournalctl/default.nix
new file mode 100644
index 000000000000..bf492532f363
--- /dev/null
+++ b/pkgs/applications/misc/qjournalctl/default.nix
@@ -0,0 +1,28 @@
+{ stdenv, fetchFromGitHub, qtbase, qmake }:
+
+stdenv.mkDerivation rec {
+  pname = "qjournalctl";
+  version = "unstable-2018-11-25";
+
+  src = fetchFromGitHub {
+    owner = "pentix";
+    repo = pname;
+    rev = "80463d38dc52e2fce457ab66114edf1fdf951e73";
+    sha256 = "10b76ywbnyvwik4apn0c1y0vjb6xg53ksxyzrh194z2ppw0c3r0r";
+  };
+
+  postPatch = ''
+    substituteInPlace qjournalctl.pro --replace /usr/ $out/
+  '';
+
+  nativeBuildInputs = [ qmake ];
+  buildInputs = [ qtbase ];
+
+  meta = with stdenv.lib; {
+    description = "Qt-based Graphical User Interface for systemd's journalctl command";
+    homepage = https://github.com/pentix/qjournalctl;
+    license = licenses.gpl3;
+    maintainers = with maintainers; [ dtzWill ];
+    platforms = platforms.all;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b660681a6b84..760661bebc71 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -18961,6 +18961,8 @@ in
 
   qjackctl = libsForQt5.callPackage ../applications/audio/qjackctl { };
 
+  qjournalctl = libsForQt5.callPackage ../applications/misc/qjournalctl { };
+
   qmapshack = libsForQt5.callPackage ../applications/misc/qmapshack { };
 
   qmediathekview = libsForQt5.callPackage ../applications/video/qmediathekview { };
