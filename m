From: "oxalica" <oxalicc@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] systembus-notify: make it autostart
Date: Wed, 20 May 2020 16:33:51 +0000
Message-ID: <88441.patch.360aa799618e@nixpkgs.nixlore.dev>
In-Reply-To: <88441@nixpkgs.nixlore.dev>
References: <88441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88441/commits/360aa799618ece2f89367eb3089e4c285ff80e6c
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/systembus-notify/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/misc/systembus-notify/default.nix b/pkgs/applications/misc/systembus-notify/default.nix
index a668c039bcc5..28c1be4219d6 100644
--- a/pkgs/applications/misc/systembus-notify/default.nix
+++ b/pkgs/applications/misc/systembus-notify/default.nix
@@ -16,7 +16,7 @@ stdenv.mkDerivation rec {
   installPhase = ''
     runHook preInstall
     install -Dm755 systembus-notify -t $out/bin
-    install -Dm644 systembus-notify.desktop -t $out/share/applications
+    install -Dm644 systembus-notify.desktop -t $out/etc/xdg/autostart
     runHook postInstall
   '';
 
