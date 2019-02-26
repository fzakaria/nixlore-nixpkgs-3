From: =?utf-8?q?Merlin_G=C3=B6ttlinger?= <megoettlinger@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Fixed dot at the end and explained license confusion
Date: Tue, 26 Feb 2019 08:52:30 +0000
Message-ID: <56403.patch.2d1fa91f9aff@nixpkgs.nixlore.dev>
In-Reply-To: <56403@nixpkgs.nixlore.dev>
References: <56403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56403/commits/2d1fa91f9aff6452a5f8694e361c12e851070b50
X-GitHub-Login: mgttlinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/science/logic/clprover/clprover.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/science/logic/clprover/clprover.nix b/pkgs/applications/science/logic/clprover/clprover.nix
index 2cce8797153c..7b0bd6ed6049 100644
--- a/pkgs/applications/science/logic/clprover/clprover.nix
+++ b/pkgs/applications/science/logic/clprover/clprover.nix
@@ -18,9 +18,9 @@ stdenv.mkDerivation rec {
   '';
 
   meta = with stdenv.lib; {
-    description = "Resolution-based theorem prover for Coalition Logic implemented in C++.";
+    description = "Resolution-based theorem prover for Coalition Logic implemented in C++";
     homepage = http://cgi.csc.liv.ac.uk/~ullrich/CLProver++/;
-    license = licenses.gpl3;
+    license = licenses.gpl3; # Note that while the website states that it is GPLv2 but the file in the zip as well as the comments in the source state it is GPLv3
     maintainers = with maintainers; [ mgttlinger ];
   };
 }
