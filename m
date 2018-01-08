From: "Will Dietz" <w@wdtz.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] networkmanager_strongswan: also don't error on deprecated decls
Date: Mon, 08 Jan 2018 17:34:40 +0000
Message-ID: <33621.patch.fe452a32aae1@nixpkgs.nixlore.dev>
In-Reply-To: <33621@nixpkgs.nixlore.dev>
References: <33621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33621/commits/fe452a32aae1a6935e5c6399760dc8ea8f31368d
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/network-manager/strongswan.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/tools/networking/network-manager/strongswan.nix b/pkgs/tools/networking/network-manager/strongswan.nix
index f26571874644..bc0c70c9369d 100644
--- a/pkgs/tools/networking/network-manager/strongswan.nix
+++ b/pkgs/tools/networking/network-manager/strongswan.nix
@@ -28,6 +28,8 @@ stdenv.mkDerivation rec {
 
   configureFlags = [ "--with-charon=${strongswanNM}/libexec/ipsec/charon-nm" ];
 
+  CFLAGS = [ "-Wno-error=deprecated-declarations" ];
+
   meta = {
     description = "NetworkManager's strongswan plugin";
     inherit (networkmanager.meta) platforms;
