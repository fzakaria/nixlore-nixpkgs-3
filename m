From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/50] gnuradio: switch to a separate file for setup-hook
Date: Sun, 05 Apr 2020 21:48:52 +0000
Message-ID: <84401.patch.25442dd8fbbd@nixpkgs.nixlore.dev>
In-Reply-To: <84401@nixpkgs.nixlore.dev>
References: <84401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84401/commits/25442dd8fbbd95d321acf4615334318adf482e01
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/radio/gnuradio/default.nix   | 10 +---------
 pkgs/applications/radio/gnuradio/setup-hook.sh |  5 +++++
 2 files changed, 6 insertions(+), 9 deletions(-)
 create mode 100755 pkgs/applications/radio/gnuradio/setup-hook.sh

diff --git a/pkgs/applications/radio/gnuradio/default.nix b/pkgs/applications/radio/gnuradio/default.nix
index dec968cd32d7..79b0baa2d20d 100644
--- a/pkgs/applications/radio/gnuradio/default.nix
+++ b/pkgs/applications/radio/gnuradio/default.nix
@@ -101,15 +101,7 @@ stdenv.mkDerivation rec {
         --replace BOOST_CONSTEXPR_OR_CONST const
   '';
 
-  # Enables composition with nix-shell
-  grcSetupHook = writeText "grcSetupHook.sh" ''
-    addGRCBlocksPath() {
-      addToSearchPath GRC_BLOCKS_PATH $1/share/gnuradio/grc/blocks
-    }
-    addEnvHooks "$targetOffset" addGRCBlocksPath
-  '';
-
-  setupHook = [ grcSetupHook ];
+  setupHook = ./setup-hook.sh;
 
   # patch wxgui and pygtk check due to python importerror in a headless environment
   # wxgtk gui will be removed in GR3.8
diff --git a/pkgs/applications/radio/gnuradio/setup-hook.sh b/pkgs/applications/radio/gnuradio/setup-hook.sh
new file mode 100755
index 000000000000..293c1f5029a5
--- /dev/null
+++ b/pkgs/applications/radio/gnuradio/setup-hook.sh
@@ -0,0 +1,5 @@
+# Enables composition with nix-shell
+addGRCBlocksPath() {
+  addToSearchPath GRC_BLOCKS_PATH $1/share/gnuradio/grc/blocks
+}
+addEnvHooks "$targetOffset" addGRCBlocksPath
