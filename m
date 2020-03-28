From: "Constantine Glen Evans" <cevans@evanslabs.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] mullvad-vpn: fix mullvad-problem-report link
Date: Sat, 28 Mar 2020 20:59:39 +0000
Message-ID: <83621.patch.1eacf626edcb@nixpkgs.nixlore.dev>
In-Reply-To: <83621@nixpkgs.nixlore.dev>
References: <83621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83621/commits/1eacf626edcbdc241854f795875717de616b66a3
X-GitHub-Login: cgevans
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/mullvad-vpn/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/networking/mullvad-vpn/default.nix b/pkgs/applications/networking/mullvad-vpn/default.nix
index fbefa871e7fa..2e4e4c732868 100644
--- a/pkgs/applications/networking/mullvad-vpn/default.nix
+++ b/pkgs/applications/networking/mullvad-vpn/default.nix
@@ -75,6 +75,7 @@ stdenv.mkDerivation rec {
 
     ln -s $out/share/mullvad/mullvad-{gui,vpn} $out/bin/
     ln -s $out/share/mullvad/resources/mullvad-daemon $out/bin/mullvad-daemon
+    ln -sf $out/share/mullvad/resources/mullvad-problem-report $out/bin/mullvad-problem-report
 
     runHook postInstall
   '';
