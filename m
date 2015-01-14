From: "Emery Hemingway" <emery@vfemail.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] plan9port: fix acme font loading
Date: Wed, 14 Jan 2015 16:59:58 +0000
Message-ID: <5771.patch.3e5a0dcf5568@nixpkgs.nixlore.dev>
In-Reply-To: <5771@nixpkgs.nixlore.dev>
References: <5771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5771/commits/3e5a0dcf5568215c4392f145b180d022dffc0068
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/system/plan9port/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/tools/system/plan9port/default.nix b/pkgs/tools/system/plan9port/default.nix
index 709f83d3cbe9..ca248da56cf1 100644
--- a/pkgs/tools/system/plan9port/default.nix
+++ b/pkgs/tools/system/plan9port/default.nix
@@ -7,6 +7,11 @@ stdenv.mkDerivation rec {
   name = "plan9port-20140306";
 
   patches = [ ./fontsrv.patch ];
+  postPatch =
+    ''
+      substituteInPlace src/cmd/acme/acme.c \
+          --replace /lib/font/bit $out/plan9/font
+    '';
 
   builder = ./builder.sh;
 
