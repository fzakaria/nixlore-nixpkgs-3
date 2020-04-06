From: "Seabass-Chan" <54417615+privateseabass@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] dash, not underscore for line 58.
Date: Mon, 06 Apr 2020 05:43:49 +0000
Message-ID: <84430.patch.78ad7b1a3fb1@nixpkgs.nixlore.dev>
In-Reply-To: <84430@nixpkgs.nixlore.dev>
References: <84430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84430/commits/78ad7b1a3fb16230667cd4d2e057eb7dac3c9796
X-GitHub-Login: CloudArtAdmins
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/protonmail-bridge/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/protonmail-bridge/default.nix b/pkgs/applications/networking/protonmail-bridge/default.nix
index e134d43ceb45..1cb1fbb91435 100644
--- a/pkgs/applications/networking/protonmail-bridge/default.nix
+++ b/pkgs/applications/networking/protonmail-bridge/default.nix
@@ -55,7 +55,7 @@ in mkDerivation {
       --set-rpath "${rpath}" \
       $out/lib/protonmail-bridge
 
-    substituteInPlace $out/share/applications/protonmail_bridge.desktop \
+    substituteInPlace $out/share/applications/protonmail-bridge.desktop \
       --replace "/usr/" "$out/" \
       --replace "Exec=protonmail-bridge" "Exec=$out/bin/protonmail-bridge"
   '';
