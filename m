From: "MGregoire" <gregoire@martinache.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Fix NetworkManager-wait-online.service
Date: Sun, 02 Dec 2018 19:37:53 +0000
Message-ID: <51407.patch.022eb6afaf84@nixpkgs.nixlore.dev>
In-Reply-To: <51407@nixpkgs.nixlore.dev>
References: <51407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51407/commits/022eb6afaf84d11097e51b101a270e45a080bc36
X-GitHub-Login: M-Gregoire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/network-manager/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/tools/networking/network-manager/default.nix b/pkgs/tools/networking/network-manager/default.nix
index 01b979c3c5bf..4e1c49064ced 100644
--- a/pkgs/tools/networking/network-manager/default.nix
+++ b/pkgs/tools/networking/network-manager/default.nix
@@ -103,6 +103,9 @@ in stdenv.mkDerivation rec {
     # FIXME: Workaround until NixOS' dbus+systemd supports at_console policy
     substituteInPlace $out/etc/dbus-1/system.d/org.freedesktop.NetworkManager.conf --replace 'at_console="true"' 'group="networkmanager"'
 
+    # Fix NetworkManager-wait-online link to NetworkManager.service
+    substituteInPlace $out/etc/systemd/system/NetworkManager-wait-online.service --replace 'NetworkManager.service' 'network-manager.service'
+
     # rename to network-manager to be in style
     mv $out/etc/systemd/system/NetworkManager.service $out/etc/systemd/system/network-manager.service
 
