From: "Will Dietz" <w@wdtz.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] purple-events: init at 2017-08-05
Date: Fri, 26 Jul 2019 17:36:17 +0000
Message-ID: <65426.patch.5a8617c4edf8@nixpkgs.nixlore.dev>
In-Reply-To: <65426@nixpkgs.nixlore.dev>
References: <65426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65426/commits/5a8617c4edf888334e2627f27b951ae95fc0d7e8
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../pidgin-plugins/purple-events/default.nix  | 26 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 28 insertions(+)
 create mode 100644 pkgs/applications/networking/instant-messengers/pidgin-plugins/purple-events/default.nix

diff --git a/pkgs/applications/networking/instant-messengers/pidgin-plugins/purple-events/default.nix b/pkgs/applications/networking/instant-messengers/pidgin-plugins/purple-events/default.nix
new file mode 100644
index 000000000000..9712a8040803
--- /dev/null
+++ b/pkgs/applications/networking/instant-messengers/pidgin-plugins/purple-events/default.nix
@@ -0,0 +1,26 @@
+{ stdenv, fetchFromGitHub, pidgin, glib, autoreconfHook, pkgconfig, intltool }:
+
+stdenv.mkDerivation rec {
+  pname = "purple-events";
+  version = "2017-08-25";
+
+  src = fetchFromGitHub {
+    owner = "sardemff7";
+    repo = pname;
+    rev = "7b01b0a2724f675dadf41a8d8e9bee203ef1ccc2";
+    sha256 = "1mhg40swa12inkdhhxf6x9c45h2dijzvdlx1325zgvs2k1vv0a3k";
+  };
+
+  nativeBuildInputs = [ autoreconfHook pkgconfig intltool ];
+  autoreconfPhase = "${stdenv.shell} ./autogen.sh";
+  buildInputs = [ pidgin glib ];
+
+  configureFlags = [ "--with-purple-plugindir=${placeholder "out"}/lib/purple-2" ];
+
+  meta = with stdenv.lib; {
+    homepage = http://purple-events.sardemff7.net/;
+    description = "libpurple events handling plugin and library";
+    license = licenses.gpl3;
+    maintainers = with maintainers; [ dtzWill ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 0304b15ac789..6d11847c88b2 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -19824,6 +19824,8 @@ in
 
   pidgin-window-merge = callPackage ../applications/networking/instant-messengers/pidgin-plugins/window-merge { };
 
+  purple-events = callPackage ../applications/networking/instant-messengers/pidgin-plugins/purple-events { };
+
   purple-discord = callPackage ../applications/networking/instant-messengers/pidgin-plugins/purple-discord { };
 
   purple-hangouts = callPackage ../applications/networking/instant-messengers/pidgin-plugins/purple-hangouts { };
