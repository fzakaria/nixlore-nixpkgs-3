From: "Franz Pletz" <fpletz@fnordicwalking.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Add new package screen-message
Date: Thu, 19 Feb 2015 18:55:33 +0000
Message-ID: <6458.patch.6265123f7a68@nixpkgs.nixlore.dev>
In-Reply-To: <6458@nixpkgs.nixlore.dev>
References: <6458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6458/commits/6265123f7a687143a9ee20888cae5e07fb08c087
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/X11/screen-message/default.nix | 22 ++++++++++++++++++++++
 pkgs/top-level/all-packages.nix           |  2 ++
 2 files changed, 24 insertions(+)
 create mode 100644 pkgs/tools/X11/screen-message/default.nix

diff --git a/pkgs/tools/X11/screen-message/default.nix b/pkgs/tools/X11/screen-message/default.nix
new file mode 100644
index 000000000000..977a82230a52
--- /dev/null
+++ b/pkgs/tools/X11/screen-message/default.nix
@@ -0,0 +1,22 @@
+{ stdenv, fetchdarcs, autoreconfHook, pkgconfig, gtk3 }:
+
+stdenv.mkDerivation {
+  name = "screen-message-0.23";
+
+  src = fetchdarcs {
+    url = "http://darcs.nomeata.de/screen-message.debian";
+    rev = "0.23-1";
+  };
+
+  buildInputs = [ autoreconfHook pkgconfig gtk3 ];
+
+  # screen-message installs its binary in $(prefix)/games per default
+  makeFlags = [ "execgamesdir=$(out)/bin" ];
+
+  meta = {
+    homepage = "http://darcs.nomeata.de/cgi-bin/darcsweb.cgi?r=screen-message.debian";
+    description = "Displays a short text fullscreen in an X11 window";
+    license = stdenv.lib.licenses.gpl2Plus;
+    maintainers = [ stdenv.lib.maintainers.fpletz ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 3a4256185dbc..5c4abe205238 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2519,6 +2519,8 @@ let
 
   screen = callPackage ../tools/misc/screen { };
 
+  screen-message = callPackage ../tools/X11/screen-message { };
+
   scrot = callPackage ../tools/graphics/scrot { };
 
   scrypt = callPackage ../tools/security/scrypt { };
