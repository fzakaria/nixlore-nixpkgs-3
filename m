From: =?utf-8?q?Tor_Hedin_Br=C3=B8nner?= <torhedinbronner@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] trash-cli: fix build by specifying checkInputs
Date: Sat, 02 Mar 2019 15:31:22 +0000
Message-ID: <56705.patch.f3f793ba3d7f@nixpkgs.nixlore.dev>
In-Reply-To: <56705@nixpkgs.nixlore.dev>
References: <56705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56705/commits/f3f793ba3d7f1e4b28a221bdf0cb5a317e2aa665
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Probably broke after a1a5ea59433257ab3a46bb67aaf05e9b7d8aa071
---
 pkgs/tools/misc/trash-cli/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/misc/trash-cli/default.nix b/pkgs/tools/misc/trash-cli/default.nix
index 7ae871afc783..6a3334165aec 100644
--- a/pkgs/tools/misc/trash-cli/default.nix
+++ b/pkgs/tools/misc/trash-cli/default.nix
@@ -28,7 +28,7 @@ python3Packages.buildPythonApplication rec {
     })
   ];
 
-  buildInputs = with python3Packages; [ nose mock ];
+  checkInputs = with python3Packages; [ nose mock ];
 
   checkPhase = "nosetests";
 
