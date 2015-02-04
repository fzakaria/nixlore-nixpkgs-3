From: "Marcus Crestani" <crestani@informatik.uni-tuebingen.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] i3: Set checkPhase only when on Linux.
Date: Wed, 04 Feb 2015 07:07:05 +0000
Message-ID: <6135.patch.8e2fb7c81658@nixpkgs.nixlore.dev>
In-Reply-To: <6135@nixpkgs.nixlore.dev>
References: <6135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6135/commits/8e2fb7c81658da0419569bce8a1efe4d2410c38b
X-GitHub-Login: cresh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/window-managers/i3/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/window-managers/i3/default.nix b/pkgs/applications/window-managers/i3/default.nix
index 19d72559c5fe..f07c1d223109 100644
--- a/pkgs/applications/window-managers/i3/default.nix
+++ b/pkgs/applications/window-managers/i3/default.nix
@@ -24,7 +24,8 @@ stdenv.mkDerivation rec {
 
   doCheck = stdenv.system == "x86_64-linux";
 
-  checkPhase = ''
+  checkPhase = stdenv.lib.optionalString (stdenv.system == "x86_64-linux")
+  ''
     ln -sf "${xdummy}/bin/xdummy" testcases/Xdummy
     (cd testcases && perl complete-run.pl -p 1)
     ! grep -q '^not ok' testcases/latest/complete-run.log
