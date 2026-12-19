From: "cinereal" <cinereal@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/22] degate: install desktop entry
Date: Sat, 19 Dec 2026 14:19:34 +0000
Message-ID: <604678.patch.625bea8cb65b@nixpkgs.nixlore.dev>
In-Reply-To: <604678@nixpkgs.nixlore.dev>
References: <604678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604678/commits/625bea8cb65baba1d048706be4f62a34f73f80bc
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude:claude-fable-5-2
---
 pkgs/by-name/de/degate/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/de/degate/package.nix b/pkgs/by-name/de/degate/package.nix
index 6f12df416f3a..8e4598d6b8f1 100644
--- a/pkgs/by-name/de/degate/package.nix
+++ b/pkgs/by-name/de/degate/package.nix
@@ -71,6 +71,11 @@ stdenv.mkDerivation rec {
     runHook postCheck
   '';
 
+  postInstall = ''
+    install -Dm644 ../etc/degate.desktop -t $out/share/applications
+    install -Dm644 ../etc/degate.png -t $out/share/icons/hicolor/256x256/apps
+  '';
+
   meta = {
     description = "Modern and open-source cross-platform software for chips reverse engineering";
     mainProgram = "Degate";
