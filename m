From: "Edd Baxter" <pieceredd@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] added crane-gps-watch - Crane GPS Watch client for Linux and Windows
Date: Sun, 21 Aug 2016 01:06:06 +0000
Message-ID: <17877.patch.e67862b40763@nixpkgs.nixlore.dev>
In-Reply-To: <17877@nixpkgs.nixlore.dev>
References: <17877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17877/commits/e67862b4076390535352e675bef6f890341b547f
X-GitHub-Login: AcouBass
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../misc/crane-gps-watch/default.nix            | 17 +++++++++++++++++
 pkgs/top-level/all-packages.nix                 |  2 ++
 2 files changed, 19 insertions(+)
 create mode 100644 pkgs/applications/misc/crane-gps-watch/default.nix

diff --git a/pkgs/applications/misc/crane-gps-watch/default.nix b/pkgs/applications/misc/crane-gps-watch/default.nix
new file mode 100644
index 000000000000..b07559162fbf
--- /dev/null
+++ b/pkgs/applications/misc/crane-gps-watch/default.nix
@@ -0,0 +1,17 @@
+{ stdenv, fetchFromGitHub, libxml2 }:
+
+stdenv.mkDerivation rec {
+  name = "crane-gps-watch";
+  src = fetchFromGitHub {
+    owner = "mru00";
+    repo = "crane_gps_watch";
+    rev = "221f99dc2925a07658f7b6e01789ced1a18cc08c";
+    sha256 = "0ji50yg85a114pdvw8k5jgfxq312frlxq67bazfaws9mkhnkpi9v";
+  };
+
+meta = {
+  homepage = "https://www.github.com/mru00/crane_gps_watch";
+  description = "Crane GPS Watch client for Linux and Windows";
+  license = stdenv.lib.licenses.gpl3;
+  };
+}
\ No newline at end of file
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index fded25cd70f1..031dec794b86 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -726,6 +726,8 @@ in
 
   cpulimit = callPackage ../tools/misc/cpulimit { };
 
+  crane-gps-watch = callPackage ../applications/misc/crane-gps-watch { };
+
   contacts = callPackage ../tools/misc/contacts { };
 
   coturn = callPackage ../servers/coturn { };
