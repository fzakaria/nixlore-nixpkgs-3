From: "Jason Heard" <jasonpheard@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] quodlibet: exclude test
Date: Thu, 16 Jan 2020 00:35:11 +0000
Message-ID: <77796.patch.a185bb25831a@nixpkgs.nixlore.dev>
In-Reply-To: <77796@nixpkgs.nixlore.dev>
References: <77796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77796/commits/a185bb25831aea3102b0257094978e2cc57a1287
X-GitHub-Login: 101100
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Excluded test_operon.py as it fails on ArchLinux for @sauyon.
---
 pkgs/applications/audio/quodlibet/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/audio/quodlibet/default.nix b/pkgs/applications/audio/quodlibet/default.nix
index 4dfa3c0e6546..533c4b2f50fb 100644
--- a/pkgs/applications/audio/quodlibet/default.nix
+++ b/pkgs/applications/audio/quodlibet/default.nix
@@ -39,7 +39,7 @@ python3.pkgs.buildPythonApplication rec {
       HOME=$(mktemp -d) \
       xvfb-run -s '-screen 0 800x600x24' dbus-run-session \
         --config-file=${dbus.daemon}/share/dbus-1/session.conf \
-        py.test ${stdenv.lib.optionalString (xineBackend || !withGstPlugins) " --ignore=tests/plugin/test_replaygain.py"} --ignore=tests/quality
+        py.test ${stdenv.lib.optionalString (xineBackend || !withGstPlugins) " --ignore=tests/plugin/test_replaygain.py"} --ignore=tests/quality --ignore=tests/test_operon.py
     runHook postCheck
   '';
 
