From: "Joachim Fasting" <joachifm@fastmail.fm>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] rtl8812au: mark as broken on grsec kernels
Date: Sun, 27 Mar 2016 00:40:35 +0000
Message-ID: <14236.patch.2182fd52addf@nixpkgs.nixlore.dev>
In-Reply-To: <14236@nixpkgs.nixlore.dev>
References: <14236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14236/commits/2182fd52addfdd83dc999fdcb36651aedf5f1877
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

All hydra builds against grsec kernels fail; builds against vanilla
kernels work.
---
 pkgs/os-specific/linux/rtl8812au/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/os-specific/linux/rtl8812au/default.nix b/pkgs/os-specific/linux/rtl8812au/default.nix
index 6279deac60ab..bc6a97029c7e 100644
--- a/pkgs/os-specific/linux/rtl8812au/default.nix
+++ b/pkgs/os-specific/linux/rtl8812au/default.nix
@@ -27,5 +27,6 @@ stdenv.mkDerivation rec {
     homepage = "https://github.com/csssuf/rtl8812au";
     license = stdenv.lib.licenses.gpl2;
     platforms = [ "x86_64-linux" "i686-linux" ];
+    broken = (kernel.features.grsecurity or false);
   };
-}
\ No newline at end of file
+}
