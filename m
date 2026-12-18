From: =?utf-8?q?=C3=A9clairevoyant?= <848000+eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] mos: add update script
Date: Fri, 18 Dec 2026 16:53:08 +0000
Message-ID: <604306.patch.6dbbc11fa3b8@nixpkgs.nixlore.dev>
In-Reply-To: <604306@nixpkgs.nixlore.dev>
References: <604306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604306/commits/6dbbc11fa3b87d4fb0cad866777fd562dcd46c1d
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mo/mos/package.nix |  2 ++
 pkgs/by-name/mo/mos/update.sh   | 12 ++++++++++++
 2 files changed, 14 insertions(+)
 create mode 100755 pkgs/by-name/mo/mos/update.sh

diff --git a/pkgs/by-name/mo/mos/package.nix b/pkgs/by-name/mo/mos/package.nix
index 2ed11eaf8ba9..580b811e711a 100644
--- a/pkgs/by-name/mo/mos/package.nix
+++ b/pkgs/by-name/mo/mos/package.nix
@@ -25,6 +25,8 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     runHook postInstall
   '';
 
+  passthru.updateScript = ./update.sh;
+
   meta = {
     description = "Smooths scrolling and set mouse scroll directions independently on macOS";
     homepage = "https://mos.caldis.me/";
diff --git a/pkgs/by-name/mo/mos/update.sh b/pkgs/by-name/mo/mos/update.sh
new file mode 100755
index 000000000000..f58c97cbb2b4
--- /dev/null
+++ b/pkgs/by-name/mo/mos/update.sh
@@ -0,0 +1,12 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash -p curl jq nix common-updater-scripts
+
+version_info=$(curl ${GITHUB_TOKEN:+" -u \":$GITHUB_TOKEN\""} --fail -sSL https://api.github.com/repos/Caldis/Mos/releases/latest)
+
+version=$(echo $version_info | jq -r '.tag_name')
+version_suffix=$(echo $version_info | jq -r '.assets[0].name | sub(".*-"; "")')
+url=$(echo $version_info | jq -r '.assets[0].browser_download_url')
+hash=$(nix-hash --to-sri --type sha256 $(nix-prefetch-url $url))
+
+sed -i '/url =/ s/-.*/-'$version_suffix'";/' "$(dirname "$(realpath "$0")")"/package.nix
+update-source-version mos $version $hash
