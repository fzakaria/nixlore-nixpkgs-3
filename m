From: "Dmitry V" <savraz@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] added symlink to chromium-browser for xdg-open to work as expected
Date: Fri, 19 Sep 2014 05:53:49 +0000
Message-ID: <4158.patch.479f1569ec09@nixpkgs.nixlore.dev>
In-Reply-To: <4158@nixpkgs.nixlore.dev>
References: <4158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4158/commits/479f1569ec09c13a868894358404831fc7132ee6
X-GitHub-Login: Eternity-Yarr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/browsers/chromium/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/browsers/chromium/default.nix b/pkgs/applications/networking/browsers/chromium/default.nix
index 4dfdca882bc8..8d3df7b94350 100644
--- a/pkgs/applications/networking/browsers/chromium/default.nix
+++ b/pkgs/applications/networking/browsers/chromium/default.nix
@@ -73,7 +73,8 @@ in stdenv.mkDerivation {
     makeWrapper "${browserBinary}" "$out/bin/chromium" \
       --set CHROMIUM_SANDBOX_BINARY_PATH "${sandboxBinary}" \
       --add-flags "${chromium.plugins.flagsEnabled}"
-
+      
+    ln -s  $out/bin/chromium $out/bin/chromium-browser
     ln -s "${chromium.browser}/share/icons" "$out/share/icons"
     cp -v "${desktopItem}/share/applications/"* "$out/share/applications"
   '';
