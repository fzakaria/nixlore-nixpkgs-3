From: "Will Dietz" <w@wdtz.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] purple-libnotify-plus: init at 2018-05-30
Date: Fri, 26 Jul 2019 17:36:18 +0000
Message-ID: <65426.patch.322fd187722d@nixpkgs.nixlore.dev>
In-Reply-To: <65426@nixpkgs.nixlore.dev>
References: <65426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65426/commits/322fd187722d6697e959d2aec17e70f29e0c3dd8
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../purple-libnotify-plus/default.nix         | 26 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 28 insertions(+)
 create mode 100644 pkgs/applications/networking/instant-messengers/pidgin-plugins/purple-libnotify-plus/default.nix

diff --git a/pkgs/applications/networking/instant-messengers/pidgin-plugins/purple-libnotify-plus/default.nix b/pkgs/applications/networking/instant-messengers/pidgin-plugins/purple-libnotify-plus/default.nix
new file mode 100644
index 000000000000..78fe365beb11
--- /dev/null
+++ b/pkgs/applications/networking/instant-messengers/pidgin-plugins/purple-libnotify-plus/default.nix
@@ -0,0 +1,26 @@
+{ stdenv, fetchFromGitHub, pidgin, glib, libnotify, purple-events, autoreconfHook, pkgconfig, intltool }:
+
+stdenv.mkDerivation rec {
+  pname = "purple-libnotify-plus";
+  version = "2018-05-30";
+
+  src = fetchFromGitHub {
+    owner = "sardemff7";
+    repo = pname;
+    rev = "67987f8427b722a2edce75678254ad27ae56297d";
+    sha256 = "0gh86dknzd064y2d8nck4p8r6ci23vwrlhgy1q75mmc0px94gz34";
+  };
+
+  nativeBuildInputs = [ autoreconfHook pkgconfig intltool ];
+  autoreconfPhase = "${stdenv.shell} ./autogen.sh";
+  buildInputs = [ pidgin glib libnotify purple-events ];
+
+  configureFlags = [ "--with-purple-plugindir=${placeholder "out"}/lib/purple-2" ];
+
+  meta = with stdenv.lib; {
+    homepage = http://purple-libnotify-plus.sardemff7.net/;
+    description = "Plugin to provide libnotify interface to Pidgin and Finch";
+    license = licenses.gpl3;
+    maintainers = with maintainers; [ dtzWill ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 6d11847c88b2..507e266919c3 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -19830,6 +19830,8 @@ in
 
   purple-hangouts = callPackage ../applications/networking/instant-messengers/pidgin-plugins/purple-hangouts { };
 
+  purple-libnotify-plus = callPackage ../applications/networking/instant-messengers/pidgin-plugins/purple-libnotify-plus { };
+
   purple-lurch = callPackage ../applications/networking/instant-messengers/pidgin-plugins/purple-lurch { };
 
   purple-matrix = callPackage ../applications/networking/instant-messengers/pidgin-plugins/purple-matrix { };
