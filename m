From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dgedit: init at 0.10.0
Date: Sat, 28 Mar 2020 14:31:30 +0000
Message-ID: <83597.patch.edd795ce6f0c@nixpkgs.nixlore.dev>
In-Reply-To: <83597@nixpkgs.nixlore.dev>
References: <83597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83597/commits/edd795ce6f0c677cb03c0ebf2b6277d8a16beba5
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Matthias Beyer <mail@beyermatthias.de>
---
 pkgs/applications/audio/dgedit/default.nix | 35 ++++++++++++++++++++++
 pkgs/top-level/all-packages.nix            |  2 ++
 2 files changed, 37 insertions(+)
 create mode 100644 pkgs/applications/audio/dgedit/default.nix

diff --git a/pkgs/applications/audio/dgedit/default.nix b/pkgs/applications/audio/dgedit/default.nix
new file mode 100644
index 000000000000..0e3b3b7af7ff
--- /dev/null
+++ b/pkgs/applications/audio/dgedit/default.nix
@@ -0,0 +1,35 @@
+{ stdenv
+, lib
+, fetchgit
+, pkg-config
+, autoreconfHook
+, libao
+, libsndfile
+, qtbase
+, qtx11extras
+, qttools
+, wrapQtAppsHook
+}:
+
+stdenv.mkDerivation rec {
+  pname = "dgedit";
+  version = "0.10.0";
+
+  src = fetchgit {
+    url = "git://git.drumgizmo.org/dgedit.git/";
+    rev = "v${version}";
+    sha256 = "11mcfa6h61q0gk0ynfpqql4lnih0m3y2z9mdjq4p1219hrapxs5q";
+    fetchSubmodules = true;
+  };
+
+  nativeBuildInputs = [ pkg-config autoreconfHook wrapQtAppsHook ];
+  buildInputs = [ qtbase qtx11extras qttools libao libsndfile ];
+
+  meta = with lib; {
+    description = "the DrumGizmo drumkit editor";
+    homepage = "https://drumgizmo.org/";
+    license = licenses.gpl3Plus;
+    platforms = platforms.linux;
+    maintainers = [ maintainers.matthiasbeyer ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index fb49cde2e6bb..925fd4ee1a7c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -17613,6 +17613,8 @@ in
     python3Packages = python36Packages;
   };
 
+  dgedit = libsForQt5.callPackage ../applications/audio/dgedit { };
+
   dgraph = callPackage ../servers/dgraph { };
 
   dico = callPackage ../servers/dico { };
