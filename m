From: =?utf-8?q?Merlin_G=C3=B6ttlinger?= <megoettlinger@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Only works on x86_64 linux
Date: Tue, 26 Feb 2019 08:52:31 +0000
Message-ID: <56403.patch.2d0235b0a532@nixpkgs.nixlore.dev>
In-Reply-To: <56403@nixpkgs.nixlore.dev>
References: <56403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56403/commits/2d0235b0a532e064ac8a8320bd09acef79b06079
X-GitHub-Login: mgttlinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/science/logic/clprover/clprover.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/science/logic/clprover/clprover.nix b/pkgs/applications/science/logic/clprover/clprover.nix
index 7b0bd6ed6049..b6ebce681937 100644
--- a/pkgs/applications/science/logic/clprover/clprover.nix
+++ b/pkgs/applications/science/logic/clprover/clprover.nix
@@ -22,5 +22,6 @@ stdenv.mkDerivation rec {
     homepage = http://cgi.csc.liv.ac.uk/~ullrich/CLProver++/;
     license = licenses.gpl3; # Note that while the website states that it is GPLv2 but the file in the zip as well as the comments in the source state it is GPLv3
     maintainers = with maintainers; [ mgttlinger ];
+    platforms = [ "x86_64-linux" ];
   };
 }
