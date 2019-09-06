From: "Robin Gloster" <mail@glob.in>
To: nixpkgs@nixlore.dev
Subject: [PATCH 090/100] libdrm: enable omap support
Date: Fri, 06 Sep 2019 12:49:14 +0000
Message-ID: <68203.patch.fe9c9f719d14@nixpkgs.nixlore.dev>
In-Reply-To: <68203@nixpkgs.nixlore.dev>
References: <68203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68203/commits/fe9c9f719d143632d31ac2b01f5f7cfbad161ce1
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fixes build for xorg.xf86videoomap
---
 pkgs/development/libraries/libdrm/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/libraries/libdrm/default.nix b/pkgs/development/libraries/libdrm/default.nix
index 257248f20a4a..11fb21fe52e2 100644
--- a/pkgs/development/libraries/libdrm/default.nix
+++ b/pkgs/development/libraries/libdrm/default.nix
@@ -28,6 +28,7 @@ stdenv.mkDerivation rec {
   mesonFlags = [
     "-Dnm-path=${stdenv.cc.targetPrefix}nm"
     "-Dinstall-test-programs=true"
+    "-Domap=true"
   ] ++ lib.optionals (stdenv.isAarch32 || stdenv.isAarch64) [
     "-Dtegra=true"
     "-Detnaviv=true"
