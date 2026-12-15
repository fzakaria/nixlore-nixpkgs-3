From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] pinentry_mac: fix update script
Date: Tue, 15 Dec 2026 12:04:29 +0000
Message-ID: <602743.patch.84180e2d7748@nixpkgs.nixlore.dev>
In-Reply-To: <602743@nixpkgs.nixlore.dev>
References: <602743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602743/commits/84180e2d7748504502f8fd57a5ce45f1aecf41f8
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The source may be copied to the store. Instead of modifying the source
in the store, modify the source in the user’s tree. This uses the same
logic as `update-source-version` to update the version and hash.

Additionally, make sure the script uses `ibtool` from Xcode and not from
the SDK, which does not have `ibtool`.

(cherry picked from commit bc680c93978c3b10ee12fb1fc33d543a27c7a722)
---
 pkgs/tools/security/pinentry/mac.nix | 12 +++++++++++-
 1 file changed, 11 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/security/pinentry/mac.nix b/pkgs/tools/security/pinentry/mac.nix
index 6b354ef48d23..bfb0e156cb84 100644
--- a/pkgs/tools/security/pinentry/mac.nix
+++ b/pkgs/tools/security/pinentry/mac.nix
@@ -71,13 +71,21 @@ stdenv.mkDerivation rec {
     updateScript = writers.writeBash "update-pinentry-mac" ''
       set -euxo pipefail
 
+      # Avoid using the SDK from Nixpkgs
+      unset DEVELOPER_DIR
+      unset SRCROOT
+
       main() {
+        macNix=$(nix-instantiate --eval --strict -A "pinentry_mac.meta.position" | sed -re 's/^"(.*):[0-9]+"$/\1/')
+        pinentry_macDir=$(dirname "$macNix")
+
         tag="$(queryLatestTag)"
         ver="$(expr "$tag" : 'v\(.*\)')"
 
         ${common-updater-scripts}/bin/update-source-version pinentry_mac "$ver"
 
-        cd ${lib.escapeShellArg ./.}
+        pushd "$pinentry_macDir"
+
         rm -rf mac
         mkdir mac
 
@@ -86,6 +94,8 @@ stdenv.mkDerivation rec {
           filename="''${path##*/}"
           /usr/bin/ibtool --compile "mac/''${filename%.*}.nib" "$path"
         done
+
+        popd
       }
 
       queryLatestTag() {
