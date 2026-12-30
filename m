From: "Nova" <mahdi.zrei@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] throne: sync core build flags with upstream
Date: Wed, 30 Dec 2026 10:08:08 +0000
Message-ID: <609376.patch.1cc5c6958636@nixpkgs.nixlore.dev>
In-Reply-To: <609376@nixpkgs.nixlore.dev>
References: <609376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609376/commits/1cc5c69586364e3ee39ced0066743468967b9412
X-GitHub-Login: Mahdi-zarei
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.6)
---
 pkgs/by-name/th/throne/package.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/th/throne/package.nix b/pkgs/by-name/th/throne/package.nix
index 97af0768b056..cecc88f3e32c 100644
--- a/pkgs/by-name/th/throne/package.nix
+++ b/pkgs/by-name/th/throne/package.nix
@@ -138,12 +138,12 @@ stdenv.mkDerivation (finalAttrs: {
       fi
     '';
 
-    # ldflags and tags are taken from script/build_go.sh
+    # ldflags and tags are taken from script/go_core.sh and script/build_go.sh
     ldflags = [
       "-w"
       "-s"
       "-X"
-      "internal/godebug.defaultGODEBUG=multipathtcp=0"
+      "runtime.godebugDefault=multipathtcp=0,tlsdemote256ecc=0,x509sslcertoverrideplatform=0"
       "-checklinkname=0"
     ];
 
@@ -156,6 +156,9 @@ stdenv.mkDerivation (finalAttrs: {
       "with_tailscale"
       "with_openvpn"
       "with_openconnect"
+      "with_ikev2"
+      "with_sstp"
+      "with_netbird"
       "badlinkname"
       "tfogo_checklinkname0"
       "with_naive_outbound"
