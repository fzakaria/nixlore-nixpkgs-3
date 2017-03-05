From: =?utf-8?q?J=C3=B6rg_Thalheim?= <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] speedread: simplify installPhase
Date: Sun, 05 Mar 2017 15:09:37 +0000
Message-ID: <23526.patch.9235c3c26bba@nixpkgs.nixlore.dev>
In-Reply-To: <23526@nixpkgs.nixlore.dev>
References: <23526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23526/commits/9235c3c26bba928779790ce8eaeb0957bd6f3745
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/speedread/default.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/misc/speedread/default.nix b/pkgs/applications/misc/speedread/default.nix
index 7b4c552f9a36..180b66fda8ce 100644
--- a/pkgs/applications/misc/speedread/default.nix
+++ b/pkgs/applications/misc/speedread/default.nix
@@ -1,8 +1,7 @@
 { stdenv, fetchFromGitHub, perl }:
 
 stdenv.mkDerivation rec {
-  version = "git-2016-09-21";
-  name = "speedread-${version}";
+  name = "speedread-unstable-2016-09-21";
 
   src = fetchFromGitHub {
     owner  = "pasky";
@@ -14,8 +13,7 @@ stdenv.mkDerivation rec {
   buildInputs = [ perl ];
 
   installPhase = ''
-    mkdir -p $out/bin
-    mv speedread $out/bin
+    install -m755 -D speedread $out/bin/speedread
   '';
 
   meta = with stdenv.lib; {
