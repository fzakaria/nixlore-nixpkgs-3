From: "Joachim Fasting" <joachifm@fastmail.fm>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rtl8723bs: only works with kernel 3.19 and later
Date: Sat, 26 Mar 2016 18:59:49 +0000
Message-ID: <14228.patch.8f5db83d9931@nixpkgs.nixlore.dev>
In-Reply-To: <14228@nixpkgs.nixlore.dev>
References: <14228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14228/commits/8f5db83d9931900974f000288c0571928c5e2ead
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See e.g., https://hydra.nixos.org/build/33512583/nixlog/1/raw
---
 pkgs/os-specific/linux/rtl8723bs/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/os-specific/linux/rtl8723bs/default.nix b/pkgs/os-specific/linux/rtl8723bs/default.nix
index 1739ac1faa70..6d55c5522f44 100644
--- a/pkgs/os-specific/linux/rtl8723bs/default.nix
+++ b/pkgs/os-specific/linux/rtl8723bs/default.nix
@@ -31,5 +31,6 @@ stdenv.mkDerivation rec {
     homepage = "https://github.com/hadess/rtl8723bs";
     license = stdenv.lib.licenses.gpl2;
     platforms = [ "x86_64-linux" "i686-linux" ];
+    broken = !stdenv.lib.versionAtLeast kernel.version "3.19";
   };
 }
