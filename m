From: =?utf-8?q?Marcial_Gai=C3=9Fert?= <gaisseml@studi.informatik.uni-stuttgart.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] caffeine-ng: remove unneeded dependencies setuptools, wheel
Date: Sun, 01 Sep 2019 18:38:12 +0000
Message-ID: <67894.patch.cdf8247b6863@nixpkgs.nixlore.dev>
In-Reply-To: <67894@nixpkgs.nixlore.dev>
References: <67894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67894/commits/cdf8247b686378915041b51a67150987418cdd61
X-GitHub-Login: marzipankaiser
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/X11/caffeine-ng/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/X11/caffeine-ng/default.nix b/pkgs/tools/X11/caffeine-ng/default.nix
index 090f8015f494..5a9a74a7388b 100644
--- a/pkgs/tools/X11/caffeine-ng/default.nix
+++ b/pkgs/tools/X11/caffeine-ng/default.nix
@@ -15,7 +15,7 @@ python3Packages.buildPythonApplication rec {
   buildInputs = [ gdk-pixbuf gobject-introspection libnotify gtk3 ];
   pythonPath = with python3Packages; [
     dbus-python docopt ewmh pygobject3 pyxdg
-    setproctitle setuptools setuptools_scm wheel
+    setproctitle setuptools_scm
   ];
 
   doCheck = false; # There are no tests.
