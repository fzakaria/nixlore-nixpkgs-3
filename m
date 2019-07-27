From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/14] Use a better workaround for upstream's issue 42
Date: Sat, 27 Jul 2019 20:22:22 +0000
Message-ID: <65480.patch.f6f46e0a16c7@nixpkgs.nixlore.dev>
In-Reply-To: <65480@nixpkgs.nixlore.dev>
References: <65480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65480/commits/f6f46e0a16c7fdedb15bd5786204727aa33ce28c
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/syncthingtray/default.nix | 13 ++-----------
 1 file changed, 2 insertions(+), 11 deletions(-)

diff --git a/pkgs/applications/misc/syncthingtray/default.nix b/pkgs/applications/misc/syncthingtray/default.nix
index db526d9f085c..eeedfa510c6d 100644
--- a/pkgs/applications/misc/syncthingtray/default.nix
+++ b/pkgs/applications/misc/syncthingtray/default.nix
@@ -42,18 +42,9 @@ mkDerivation rec {
   cmakeFlags = lib.optionals (!enablePlasmoidSupport) ["-DNO_PLASMOID=ON"]
     ++ lib.optionals (!enableKioPluginSupport) ["-DNO_FILE_ITEM_ACTION_PLUGIN=ON"]
     ++ lib.optionals systemdSupport ["-DSYSTEMD_SUPPORT=ON"]
+    # See https://github.com/Martchus/syncthingtray/issues/42
+    ++ lib.optionals enablePlasmoidSupport ["-DQT_PLUGIN_DIR:STRING=${placeholder "out"}/lib/qt-5"]
   ;
-  # Without this hook, `make install` fails since it tries to write to ${qtbase.out}/lib/qt-<version>/...
-  # This is kind of ugly, but it works and it'll probably be quicker than to
-  # bother the author of this program as he's using arch Linux and he'll probably be surprised that we
-  # modify the prefix of our packages and not using `make DESTDIR= install`.
-  # See https://github.com/Martchus/syncthingtray/issues/42
-  preInstall = ''
-    echo grepping for ${qtbase.out} as \$qtbase in install files inside the build directory
-    grep -l -R ${qtbase.out}/lib/qt- | while read f; do
-      substituteInPlace "$f" --replace ${qtbase.out} ${placeholder "out"}
-    done
-  '';
 
   meta = with lib; {
     homepage = "https://github.com/Martchus/syncthingtray";
