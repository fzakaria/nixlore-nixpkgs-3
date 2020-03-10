From: "James Kay" <twey@twey.co.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] meson: add dontAddMesonBuildType flag
Date: Tue, 10 Mar 2020 17:29:18 +0000
Message-ID: <82264.patch.5d0b9ae82f36@nixpkgs.nixlore.dev>
In-Reply-To: <82264@nixpkgs.nixlore.dev>
References: <82264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82264/commits/5d0b9ae82f36d1fb7a3b697df20f36b297cdfb77
X-GitHub-Login: Twey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add a `dontAddMesonBuildType` flag that disables adding `--buildtype=plain` to the Meson command.

Co-authored-by: Jan Tojnar <jtojnar@gmail.com>
---
 pkgs/development/tools/build-managers/meson/setup-hook.sh | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/tools/build-managers/meson/setup-hook.sh b/pkgs/development/tools/build-managers/meson/setup-hook.sh
index 3e8124d9be84..ce59d9a9543c 100644
--- a/pkgs/development/tools/build-managers/meson/setup-hook.sh
+++ b/pkgs/development/tools/build-managers/meson/setup-hook.sh
@@ -21,9 +21,11 @@ mesonConfigurePhase() {
         -Dwrap_mode=${mesonWrapMode:-nodownload} \
         $mesonFlags"
 
-    mesonBuildType="${mesonBuildType-plain}"
-    mesonBuildTypeFlag="${mesonBuildType:+--buildtype=${mesonBuildType@Q} }"
-    mesonFlags="${crossMesonFlags+$crossMesonFlags }$mesonBuildTypeFlag$mesonFlags"
+    if [[ -z "${dontAddMesonBuildType-}" ]]; then
+        mesonFlags="--buildtype=${mesonBuildType:-plain} $mesonFlags"
+    fi
+
+    mesonFlags="${crossMesonFlags+$crossMesonFlags }$mesonFlags"
 
     echo "meson flags: $mesonFlags ${mesonFlagsArray[@]}"
 
