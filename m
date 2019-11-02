From: "Cole Mickens" <cole.mickens@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] notekit: init at unstable-FIXME
Date: Sat, 02 Nov 2019 00:17:34 +0000
Message-ID: <72503.patch.c8a66050fc69@nixpkgs.nixlore.dev>
In-Reply-To: <72503@nixpkgs.nixlore.dev>
References: <72503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72503/commits/c8a66050fc69ad18c65a0fb6f7132fb0755d5119
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/notekit/default.nix | 36 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 38 insertions(+)
 create mode 100644 pkgs/applications/editors/notekit/default.nix

diff --git a/pkgs/applications/editors/notekit/default.nix b/pkgs/applications/editors/notekit/default.nix
new file mode 100644
index 000000000000..6d951362bded
--- /dev/null
+++ b/pkgs/applications/editors/notekit/default.nix
@@ -0,0 +1,36 @@
+{ stdenv, fetchFromGitHub, wrapGAppsHook
+, cmake, pkgconfig
+, gtkmm3, gtksourceviewmm, gtksourceview3
+, jsoncpp
+}:
+
+stdenv.mkDerivation rec {
+  pname = "notekit-unstable";
+  version = "6c7aa1c37b494ba10a33ed0709a902b6f56ea76c";
+
+  src = fetchFromGitHub {
+    owner = "blackhole89";
+    repo = "notekit";
+    rev = version;
+    sha256 = "0dsnkdjhs0qpp4v075xnjb5jjmccp84bv5rl5c8r5790rply6yc7";
+  };
+
+  nativeBuildInputs = [
+    pkgconfig cmake wrapGAppsHook
+    #cmake ninja libxml2
+    #python3 perl itstool desktop-file-utils
+  ];
+
+  buildInputs = [
+    gtkmm3 gtksourceviewmm
+    jsoncpp gtksourceview3
+  ];
+
+  meta = with stdenv.lib; {
+    homepage = "https://github.com/blackhole89/notekit";
+    description = "A GTK3 hierarchical markdown notetaking application with tablet support";
+    maintainers = [];
+    license = licenses.gpl3;
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 6c9a78ab6f00..acc1094b5f11 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -20124,6 +20124,8 @@ in
 
   nomacs = libsForQt5.callPackage ../applications/graphics/nomacs { };
 
+  notekit = callPackage ../applications/editors/notekit { };
+
   notepadqq = libsForQt5.callPackage ../applications/editors/notepadqq { };
 
   notbit = callPackage ../applications/networking/mailreaders/notbit { };
