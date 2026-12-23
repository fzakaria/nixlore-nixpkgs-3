From: "Uriel" <imurx@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] umoupen: 0.9.66 -> 0.9.66+716
Date: Wed, 23 Dec 2026 08:20:35 +0000
Message-ID: <606315.patch.f9f6ea4360fd@nixpkgs.nixlore.dev>
In-Reply-To: <606315@nixpkgs.nixlore.dev>
References: <606315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606315/commits/f9f6ea4360fd3f9f48409457ee023ea3445b6da3
X-GitHub-Login: ImUrX
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/um/umoupen/package.nix | 13 ++++++++-----
 pkgs/by-name/um/umoupen/update.sh   | 12 +++++++-----
 2 files changed, 15 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/um/umoupen/package.nix b/pkgs/by-name/um/umoupen/package.nix
index a406dd13b977..6866ec2f627e 100644
--- a/pkgs/by-name/um/umoupen/package.nix
+++ b/pkgs/by-name/um/umoupen/package.nix
@@ -11,19 +11,22 @@
 let
   pname = "umoupen";
   appname = "Umoupen";
-  version = "0.9.66";
+  version = "0.9.66+716";
 
   inherit (stdenvNoCC.hostPlatform) system;
 
   src =
+    let
+      github_version = lib.join "." (lib.dropEnd 2 (lib.splitVersion version));
+    in
     {
       x86_64-linux = fetchurl {
-        url = "https://github.com/umousoft/umoupen-releases/releases/download/v${version}/Umoupen-x86_64.AppImage";
-        hash = "sha256-vD3RLhIuY/NtgHgDH8TrXx+2WmxOqeFgoZu0dkMAFUY=";
+        url = "https://github.com/umousoft/umoupen-releases/releases/download/v${github_version}/Umoupen-x86_64.AppImage";
+        hash = "sha256-M34gRNrDkUzDog9lK5qt6xE8zecOO3zR8iuCpX8nKfk=";
       };
       aarch64-darwin = fetchurl {
-        url = "https://github.com/umousoft/umoupen-releases/releases/download/v${version}/Umoupen-mac-arm.zip";
-        hash = "sha256-7TrXI8LJGD/wGa7fNl3Lb0yMwsfXW2oRQfd9C8dCgtE=";
+        url = "https://github.com/umousoft/umoupen-releases/releases/download/v${github_version}/Umoupen-mac-arm.zip";
+        hash = "sha256-o0WITRQjXH+s3lbo+dNX0ahA6WxvyUD1Bh2S5XTiWgM=";
       };
     }
     .${system} or (throw "umoupen: ${system} is unsupported.");
diff --git a/pkgs/by-name/um/umoupen/update.sh b/pkgs/by-name/um/umoupen/update.sh
index 93ac9e976b5c..dcd765ab77b0 100755
--- a/pkgs/by-name/um/umoupen/update.sh
+++ b/pkgs/by-name/um/umoupen/update.sh
@@ -1,18 +1,20 @@
 #!/usr/bin/env nix-shell
-#!nix-shell -I nixpkgs=./. --pure -i bash -p bash cacert curl jq nix common-updater-scripts
+#!nix-shell -I nixpkgs=./. --pure -i bash -p bash cacert curl luajitPackages.cjson jq nix common-updater-scripts
 set -euo pipefail
 
 nix() { command nix --extra-experimental-features nix-command "$@"; }
 
-new_version="$(curl -s ${GITHUB_TOKEN:+-u ":$GITHUB_TOKEN"} "https://api.github.com/repos/umousoft/umoupen-releases/releases/latest" | jq -r '.tag_name[1:]')"
+update_data="$(curl -s "https://umoupen.app/releases/current.lua" | lua2json)"
+new_version="$(echo $update_data | jq -r '.version')"
+new_version_with_build="$new_version+$(echo $update_data | jq -r '.build')"
 old_version="$(nix eval --raw -f . umoupen.version)"
 
-if [[ "$new_version" == "$old_version" ]]; then
+if [[ "$new_version_with_build" == "$old_version" ]]; then
     echo "Already up to date."
     exit 0
 fi
 
-echo "Updating umoupen from $old_version to $new_version..."
+echo "Updating umoupen from $old_version to $new_version_with_build..."
 
 for pair in \
     'x86_64-linux:x86_64.AppImage' \
@@ -26,5 +28,5 @@ do
         "https://github.com/umousoft/umoupen-releases/releases/download/v$new_version/$asset" | jq -r '.hash')"
 
     echo "$system ($asset): hash = $hash"
-    update-source-version umoupen "$new_version" "$hash" --system="$system" --ignore-same-version
+    update-source-version umoupen "$new_version_with_build" "$hash" --system="$system" --ignore-same-version
 done
