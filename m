From: "David Anderson" <dave@natulte.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] Add the default acl.json to the derivation.
Date: Sun, 19 Jan 2020 07:52:23 +0000
Message-ID: <78008.patch.b46ea3c72c4a@nixpkgs.nixlore.dev>
In-Reply-To: <78008@nixpkgs.nixlore.dev>
References: <78008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78008/commits/b46ea3c72c4a119c99dbc94c8610b8791bec02ec
X-GitHub-Login: danderson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is used by the nixos module as the default ACL.
---
 pkgs/servers/tailscale/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/servers/tailscale/default.nix b/pkgs/servers/tailscale/default.nix
index 1f69cf1e0ab8..ded300b14771 100644
--- a/pkgs/servers/tailscale/default.nix
+++ b/pkgs/servers/tailscale/default.nix
@@ -20,9 +20,11 @@ stdenv.mkDerivation rec {
     libPath = lib.makeLibraryPath [ glibc ];
     ldLinux = "${libPath}/ld-linux-x86-64.so.2";
   in ''
-    mkdir -p $out/sbin
+    mkdir -p $out/sbin $out/etc
     cd usr/sbin
     cp * $out/sbin
+    cd ../../etc/tailscale
+    cp acl.json $out/etc/acl.json
 
     patchelf --set-rpath "${libPath}" $out/sbin/relaynode
     patchelf --set-interpreter "${ldLinux}" $out/sbin/relaynode
