From: "Andrew Marshall" <andrew@johnandrewmarshall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libcandberra: disable parallel installing
Date: Sat, 02 Jan 2027 04:58:23 +0000
Message-ID: <610438.patch.a7803a1515f5@nixpkgs.nixlore.dev>
In-Reply-To: <610438@nixpkgs.nixlore.dev>
References: <610438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610438/commits/a7803a1515f5a151d19fedb208e5ed182b9a4fc5
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Would fail to build with as few as `--cores 3` with:

> ld.bfd: cannot find -lcanberra: No such file or directory
---
 pkgs/by-name/li/libcanberra/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/li/libcanberra/package.nix b/pkgs/by-name/li/libcanberra/package.nix
index 7c8f51c0aaad..8d77b35be5ac 100644
--- a/pkgs/by-name/li/libcanberra/package.nix
+++ b/pkgs/by-name/li/libcanberra/package.nix
@@ -75,6 +75,7 @@ stdenv.mkDerivation (finalAttrs: {
   '';
 
   enableParallelBuilding = true;
+  enableParallelInstalling = false;
 
   passthru = lib.optionalAttrs (gtkSupport != null) {
     gtkModule = if gtkSupport == "gtk2" then "/lib/gtk-2.0" else "/lib/gtk-3.0/";
