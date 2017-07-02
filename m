From: "Samuel W. Flint" <swflint@flintfam.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] Define the derivation for x11idle
Date: Sun, 02 Jul 2017 19:50:31 +0000
Message-ID: <27062.patch.1fb3d5e2a2ac@nixpkgs.nixlore.dev>
In-Reply-To: <27062@nixpkgs.nixlore.dev>
References: <27062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27062/commits/1fb3d5e2a2ac4f10873c6c683ef2e8a99a893158
X-GitHub-Login: swflint
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Retrieving from org-mode's current origin/master
---
 pkgs/tools/misc/x11idle/default.nix | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)
 create mode 100644 pkgs/tools/misc/x11idle/default.nix

diff --git a/pkgs/tools/misc/x11idle/default.nix b/pkgs/tools/misc/x11idle/default.nix
new file mode 100644
index 000000000000..1d11730a8aae
--- /dev/null
+++ b/pkgs/tools/misc/x11idle/default.nix
@@ -0,0 +1,16 @@
+{ stdenv, xlibs, fetchgit }:
+
+stdenv.mkDerivation { name = "x11idle";
+      src = fetchgit{ url = "git://orgmode.org/org-mode.git";
+                      rev = "fbd865941f3105f689f78bf053bb3b353b9b8a23";
+                      sha256 = "0ma3m48f4s38xln0gl1ww9i5x28ij0ipxc94kx5h2931zy7lqzvz"; };
+      installPhase = "mkdir -p $out/bin; gcc -lXss -lX11 $src/contrib/scripts/x11idle.c -o $out/bin/x11idle";
+      unpackPhase = ":";
+      buildInputs = [ xlibs.libXScrnSaver xlibs.libX11 ];
+      meta = {
+           description = "Gather the current idle time from X11.";
+           homepage = "http://orgmode.org/";
+           license = stdenv.lib.licenses.free;
+           platforms = stdenv.lib.platforms.linux;
+           maintainers = [ stdenv.lib.maintainers.swflint ];
+      }; }
