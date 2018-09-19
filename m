From: "Rok Garbas" <rok@garbas.si>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] networkmaneger-openvpn: temporarily fix openvpn plugin
Date: Wed, 19 Sep 2018 16:06:13 +0000
Message-ID: <46901.patch.31d73ab00d91@nixpkgs.nixlore.dev>
In-Reply-To: <46901@nixpkgs.nixlore.dev>
References: <46901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46901/commits/31d73ab00d9123d7fb664e6df28447da96ec0153
X-GitHub-Login: garbas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/network-manager/openvpn/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/tools/networking/network-manager/openvpn/default.nix b/pkgs/tools/networking/network-manager/openvpn/default.nix
index 0d3a4174744f..946f42b90e56 100644
--- a/pkgs/tools/networking/network-manager/openvpn/default.nix
+++ b/pkgs/tools/networking/network-manager/openvpn/default.nix
@@ -30,6 +30,10 @@ in stdenv.mkDerivation rec {
     "--localstatedir=/" # needed for the management socket under /run/NetworkManager
   ];
 
+  postInstall = ''
+    sed -i -e "s|plugin=|plugin=$out/lib/NetworkManager/|" $out/lib/NetworkManager/VPN/nm-openvpn-service.name
+  '';
+
   passthru = {
     updateScript = gnome3.updateScript {
       packageName = pname;
