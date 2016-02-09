From: "Robin Gloster" <mail@glob.in>
To: nixpkgs@nixlore.dev
Subject: [PATCH 097/100] dietlibc.i686-linux: disable pic
Date: Tue, 09 Feb 2016 15:48:14 +0000
Message-ID: <12895.patch.fbb8067aa12e@nixpkgs.nixlore.dev>
In-Reply-To: <12895@nixpkgs.nixlore.dev>
References: <12895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12895/commits/fbb8067aa12e2e74b60c255e3194942eb46770e4
X-GitHub-Login: globin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/dietlibc/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/os-specific/linux/dietlibc/default.nix b/pkgs/os-specific/linux/dietlibc/default.nix
index 7a2d94100fa5..12ffbfbc5ce4 100644
--- a/pkgs/os-specific/linux/dietlibc/default.nix
+++ b/pkgs/os-specific/linux/dietlibc/default.nix
@@ -13,7 +13,8 @@ stdenv.mkDerivation {
   inherit glibc;
   kernelHeaders = glibc.linuxHeaders;
 
-  hardeningDisable = [ "stackprotector" ];
+  hardeningDisable = [ "stackprotector" ]
+    ++ stdenv.lib.optional stdenv.isi686 "pic";
 
   patches = [
 
