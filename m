From: "entonderfurchtlose" <31563661+entonderfurchtlose@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mathematica: 11.3 -> 12.0
Date: Fri, 21 Jun 2019 14:25:02 +0000
Message-ID: <63620.patch.362328092103@nixpkgs.nixlore.dev>
In-Reply-To: <63620@nixpkgs.nixlore.dev>
References: <63620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63620/commits/3623280921031e44b1106cb07bcb73d31cd35f5c
X-GitHub-Login: entonderfurchtlose
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/science/math/mathematica/default.nix | 5 +++--
 pkgs/applications/science/math/mathematica/l10ns.nix   | 6 ++++++
 2 files changed, 9 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/science/math/mathematica/default.nix b/pkgs/applications/science/math/mathematica/default.nix
index 165a56605579..0c14cf4a1b55 100644
--- a/pkgs/applications/science/math/mathematica/default.nix
+++ b/pkgs/applications/science/math/mathematica/default.nix
@@ -99,8 +99,9 @@ stdenv.mkDerivation rec {
 
     # Fix xkeyboard config path for Qt
     for path in mathematica Mathematica; do
-      line=$(grep -n QT_PLUGIN_PATH $path | sed 's/:.*//')
-      sed -i -e "$line iexport QT_XKB_CONFIG_ROOT=\"${xkeyboard_config}/share/X11/xkb\"" $path
+      for line in $(grep -n QT_PLUGIN_PATH $path | sed 's/:.*//'); do
+          sed -i -e "$line iexport QT_XKB_CONFIG_ROOT=\"${xkeyboard_config}/share/X11/xkb\"" $path
+      done
     done
   '';
 
diff --git a/pkgs/applications/science/math/mathematica/l10ns.nix b/pkgs/applications/science/math/mathematica/l10ns.nix
index 065360a112d8..5ea788f63cfa 100644
--- a/pkgs/applications/science/math/mathematica/l10ns.nix
+++ b/pkgs/applications/science/math/mathematica/l10ns.nix
@@ -4,6 +4,12 @@ with lib;
 {
   l10ns = flip map
   [
+    {
+      version = "12.0.0";
+      lang = "en";
+      language = "English";
+      sha256 = "b9fb71e1afcc1d72c200196ffa434512d208fa2920e207878433f504e58ae9d7";
+    }
     {
       version = "11.3.0";
       lang = "en";
