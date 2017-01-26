From: "Cray Elliott" <MP2E@archlinux.us>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] mwprocapture: simplify x86_64 vs x86 test
Date: Thu, 26 Jan 2017 04:47:45 +0000
Message-ID: <22160.patch.d94705d96aa6@nixpkgs.nixlore.dev>
In-Reply-To: <22160@nixpkgs.nixlore.dev>
References: <22160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22160/commits/d94705d96aa64313a7fd5515f88a1e01ed950a00
X-GitHub-Login: MP2E
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/mwprocapture/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/os-specific/linux/mwprocapture/default.nix b/pkgs/os-specific/linux/mwprocapture/default.nix
index d83220d97c87..f09e9543c48d 100644
--- a/pkgs/os-specific/linux/mwprocapture/default.nix
+++ b/pkgs/os-specific/linux/mwprocapture/default.nix
@@ -8,7 +8,7 @@ assert (stdenv.system == "x86_64-linux") || (stdenv.system == "i686-linux");
 
 let
   bits =
-  if stdenv.system == "x86_64-linux" then "64"
+  if stdenv.is64bit then "64"
   else "32";
 
   libpath = stdenv.lib.makeLibraryPath [ stdenv.cc.cc stdenv.glibc alsaLib ];
