From: "4evy" <git@evy.pink>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ice-bar: preserve hardened runtime when re-signing
Date: Sun, 27 Dec 2026 20:06:37 +0000
Message-ID: <608196.patch.78b27bd7e707@nixpkgs.nixlore.dev>
In-Reply-To: <608196@nixpkgs.nixlore.dev>
References: <608196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608196/commits/78b27bd7e70715d161c47c528d7ebc9fef6ae92c
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ic/ice-bar/package.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ic/ice-bar/package.nix b/pkgs/by-name/ic/ice-bar/package.nix
index c10eb8d5e933..03d130361942 100644
--- a/pkgs/by-name/ic/ice-bar/package.nix
+++ b/pkgs/by-name/ic/ice-bar/package.nix
@@ -35,7 +35,11 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     cp -R Ice.app "$app"
 
     plutil -insert SUEnableAutomaticChecks -bool NO "$app/Contents/Info.plist"
-    rcodesign sign --shallow --code-signature-flags hard --code-signature-flags kill "$app"
+    rcodesign sign --shallow \
+      --code-signature-flags hard \
+      --code-signature-flags kill \
+      --code-signature-flags runtime \
+      "$app"
 
     runHook postInstall
   '';
