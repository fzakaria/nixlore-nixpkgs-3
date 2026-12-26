From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/81] libvirt: remove obsolete substitution
Date: Sat, 26 Dec 2026 17:02:13 +0000
Message-ID: <607698.patch.170a4ddb812a@nixpkgs.nixlore.dev>
In-Reply-To: <607698@nixpkgs.nixlore.dev>
References: <607698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607698/commits/170a4ddb812ae391b19587a58a1a125766376167
X-GitHub-Login: guitargeek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/libvirt/libvirt/commit/a3977c246ea63224443bafc602f891d76ed37979
---
 pkgs/by-name/li/libvirt/package.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/by-name/li/libvirt/package.nix b/pkgs/by-name/li/libvirt/package.nix
index fd251c221873..5840f2db2906 100644
--- a/pkgs/by-name/li/libvirt/package.nix
+++ b/pkgs/by-name/li/libvirt/package.nix
@@ -275,9 +275,6 @@ stdenv.mkDerivation rec {
         --replace "gmake" "make" \
         --replace "ggrep" "grep"
 
-      substituteInPlace src/util/virpolkit.h \
-        --replace '"/usr/bin/pkttyagent"' '"${if isLinux then polkit.bin else "/usr"}/bin/pkttyagent"'
-
       substituteInPlace src/util/virpci.c \
          --replace '/lib/modules' '${
            if isLinux then "/run/booted-system/kernel-modules" else ""
