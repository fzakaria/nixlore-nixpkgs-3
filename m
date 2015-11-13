From: "Svend Sorensen" <svend@ciffer.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 24/64] ipmitool: Fix build on darwin
Date: Fri, 13 Nov 2015 03:11:41 +0000
Message-ID: <11001.patch.95282e3cfc8f@nixpkgs.nixlore.dev>
In-Reply-To: <11001@nixpkgs.nixlore.dev>
References: <11001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11001/commits/95282e3cfc8f9e1173ff1ea2821442da2e6f7fa8
X-GitHub-Login: pikajude
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

s6_addr16 is not available on Mac OS X.
---
 pkgs/tools/system/ipmitool/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/tools/system/ipmitool/default.nix b/pkgs/tools/system/ipmitool/default.nix
index 987648e69af5..930778fe573f 100644
--- a/pkgs/tools/system/ipmitool/default.nix
+++ b/pkgs/tools/system/ipmitool/default.nix
@@ -12,6 +12,10 @@ stdenv.mkDerivation {
     sha256 = "0y6g8xg9p854n7xm3kds8m3d53jrsllnknp8lcr3jscf99j4x5ph";
   };
 
+  patchPhase = stdenv.lib.optionalString stdenv.isDarwin ''
+    substituteInPlace src/plugins/ipmi_intf.c --replace "s6_addr16" "s6_addr"
+  '';
+
   buildInputs = [ openssl ];
 
   preConfigure = ''
