From: "Jonas de Faria Alves" <jonasfa@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 28/77] android-cli: improve passthru.updateScript
Date: Mon, 07 Dec 2026 12:51:30 +0000
Message-ID: <598753.patch.a73821b1a9ec@nixpkgs.nixlore.dev>
In-Reply-To: <598753@nixpkgs.nixlore.dev>
References: <598753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598753/commits/a73821b1a9ecf910f8d04ad178f7d4fca173f75d
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/an/android-cli/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/an/android-cli/package.nix b/pkgs/by-name/an/android-cli/package.nix
index c69c9b8e5618..a398a8af4d21 100644
--- a/pkgs/by-name/an/android-cli/package.nix
+++ b/pkgs/by-name/an/android-cli/package.nix
@@ -71,7 +71,7 @@ stdenv.mkDerivation (finalAttrs: {
       #!/usr/bin/env nix-shell
       #!nix-shell -i bash -p curl gnugrep coreutils common-updater-scripts
       set -eu -o pipefail
-      latestVersion="$(curl -sS https://developer.android.com/tools/agents/android-cli/release-notes.md.txt | grep -E "^## Version" | head -n1 | cut -d' ' -f3 | cut -d- -f3-)"
+      latestVersion="$(curl -sS https://dl.google.com/android/cli/latest/linux_x86_64/METADATA | grep "^version=" | cut -d'=' -f2)"
       for platform in ${toString finalAttrs.meta.platforms}; do
         update-source-version android-cli "$latestVersion" --ignore-same-version --source-key=passthru.platformData.$platform
       done
