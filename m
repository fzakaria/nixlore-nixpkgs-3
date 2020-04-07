From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Update default.nix
Date: Tue, 07 Apr 2020 14:30:19 +0000
Message-ID: <84611.patch.1bfdc132e2cc@nixpkgs.nixlore.dev>
In-Reply-To: <84611@nixpkgs.nixlore.dev>
References: <84611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84611/commits/1bfdc132e2cca6c8787714436cd43a75c230b292
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/emulators/stella/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/misc/emulators/stella/default.nix b/pkgs/misc/emulators/stella/default.nix
index 707b3392170d..8cc79ea0938a 100644
--- a/pkgs/misc/emulators/stella/default.nix
+++ b/pkgs/misc/emulators/stella/default.nix
@@ -15,6 +15,8 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [ pkgconfig ];
   buildInputs = [ SDL2 ];
+  
+  enableParallelBuild = true;
 
   meta = {
     description = "An open-source Atari 2600 VCS emulator";
