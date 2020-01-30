From: "_" <a@b.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qjournalctl: init at 0.6.2
Date: Thu, 30 Jan 2020 07:24:36 +0000
Message-ID: <78815.patch.8cd1f275c11d@nixpkgs.nixlore.dev>
In-Reply-To: <78815@nixpkgs.nixlore.dev>
References: <78815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78815/commits/8cd1f275c11d447f42161adf49242e7629695897
X-GitHub-Login: SRGOM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../system/qjournalctl/default.nix            | 36 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 38 insertions(+)
 create mode 100644 pkgs/applications/system/qjournalctl/default.nix

diff --git a/pkgs/applications/system/qjournalctl/default.nix b/pkgs/applications/system/qjournalctl/default.nix
new file mode 100644
index 000000000000..c5239cf546d0
--- /dev/null
+++ b/pkgs/applications/system/qjournalctl/default.nix
@@ -0,0 +1,36 @@
+{ 
+  stdenv,
+  fetchFromGitHub,
+  qtbase,
+  qmake,
+  pkgconfig,
+  libssh,
+	wrapQtAppsHook
+}:
+
+stdenv.mkDerivation rec {
+  pname = "qjournalctl";
+  version = "0.6.2";
+
+  src = fetchFromGitHub {
+    owner = "pentix";
+    repo = pname;
+    rev = "v${version}";
+    sha256 = "08qfcf5yrfzsis9gkawkhshwmmi0jqw8xv23925hqass4a2xz704";
+  };
+
+  postPatch = ''
+    substituteInPlace qjournalctl.pro --replace /usr/ $out/
+  '';
+
+  nativeBuildInputs = [ qmake pkgconfig libssh ];
+  buildInputs = [ qtbase wrapQtAppsHook];
+
+  meta = with stdenv.lib; {
+    description = "Qt-based Graphical User Interface for systemd's journalctl command";
+    homepage = https://github.com/pentix/qjournalctl;
+    license = licenses.gpl3;
+    maintainers = with maintainers; [ dtzWill srgom ];
+    platforms = platforms.all;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 9b6f410493a9..75b4d57bee74 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5990,6 +5990,8 @@ in
 
   qjoypad = callPackage ../tools/misc/qjoypad { };
 
+	qjournalctl = libsForQt5.callPackage ../applications/system/qjournalctl {};
+
   qownnotes = libsForQt5.callPackage ../applications/office/qownnotes { };
 
   qpdf = callPackage ../development/libraries/qpdf { };
