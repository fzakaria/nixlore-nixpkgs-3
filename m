From: "Yochai" <yochai@titat.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] fixup! rtl8812au: init at 4.2.2
Date: Thu, 03 Sep 2015 10:03:48 +0000
Message-ID: <9632.patch.115149a70dcb@nixpkgs.nixlore.dev>
In-Reply-To: <9632@nixpkgs.nixlore.dev>
References: <9632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9632/commits/115149a70dcb2004be6a40e9fb78be399ad284b4
X-GitHub-Login: yochai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/rtl8812au/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/os-specific/linux/rtl8812au/default.nix b/pkgs/os-specific/linux/rtl8812au/default.nix
index a16e102bc088..10abde50bb17 100644
--- a/pkgs/os-specific/linux/rtl8812au/default.nix
+++ b/pkgs/os-specific/linux/rtl8812au/default.nix
@@ -1,5 +1,6 @@
 { stdenv, fetchFromGitHub, kernel }:
 
+assert !kernel.features ? grsecurity;
 stdenv.mkDerivation rec {
   name = "rtl8812au-${kernel.version}-${version}";
   version = "4.2.2-1";
@@ -28,4 +29,4 @@ stdenv.mkDerivation rec {
     license = stdenv.lib.licenses.gpl2;
     platforms = [ "x86_64-linux" "i686-linux" ];
   };
-}
\ No newline at end of file
+}
