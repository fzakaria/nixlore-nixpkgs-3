From: =?utf-8?q?Jo=C3=ABl_Miramon?= <joel@miramon.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] networkmanager-openconnect: support private connections
Date: Thu, 31 Dec 2026 17:11:59 +0000
Message-ID: <609902.patch.d12e77405fab@nixpkgs.nixlore.dev>
In-Reply-To: <609902@nixpkgs.nixlore.dev>
References: <609902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609902/commits/d12e77405fab50aec41aebf87298e6694443a09e
X-GitHub-Login: jmir1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See https://gitlab.gnome.org/GNOME/NetworkManager-openconnect/-/merge_requests/88
---
 pkgs/by-name/ne/networkmanager-openconnect/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ne/networkmanager-openconnect/package.nix b/pkgs/by-name/ne/networkmanager-openconnect/package.nix
index 75970ec83e46..20ee90a83b67 100644
--- a/pkgs/by-name/ne/networkmanager-openconnect/package.nix
+++ b/pkgs/by-name/ne/networkmanager-openconnect/package.nix
@@ -35,6 +35,7 @@ stdenv.mkDerivation rec {
     (replaceVars ./fix-paths.patch {
       inherit kmod openconnect;
     })
+    ./private-connections.patch
   ];
 
   buildInputs = [
