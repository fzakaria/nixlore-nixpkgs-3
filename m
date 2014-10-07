From: "Ian-Woo Kim" <ianwookim@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] proot: remove unnecessary phases
Date: Tue, 07 Oct 2014 00:43:14 +0000
Message-ID: <4406.patch.6a0396ce0127@nixpkgs.nixlore.dev>
In-Reply-To: <4406@nixpkgs.nixlore.dev>
References: <4406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4406/commits/6a0396ce012758e22f28d859eaf54a7dd86f4165
X-GitHub-Login: wavewave
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/system/proot/default.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/pkgs/tools/system/proot/default.nix b/pkgs/tools/system/proot/default.nix
index 19f88a0e5b28..f338521b87cd 100644
--- a/pkgs/tools/system/proot/default.nix
+++ b/pkgs/tools/system/proot/default.nix
@@ -16,10 +16,6 @@ stdenv.mkDerivation rec {
     substituteInPlace GNUmakefile --replace "/usr/local" "$out"
   '';
 
-  phases = [ "unpackPhase" "buildPhase" "installPhase" ];
-
-
-
   sourceRoot = "git-export/src";
 
   meta = with stdenv.lib; {
