From: "Nicolas B. Pierron" <nicolas.b.pierron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 20/31] Fix konfig, in order to propagate its dependencies on configparser and argparse.
Date: Thu, 11 Dec 2014 23:06:56 +0000
Message-ID: <5301.patch.c74c6360e07f@nixpkgs.nixlore.dev>
In-Reply-To: <5301@nixpkgs.nixlore.dev>
References: <5301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5301/commits/c74c6360e07f997843db2b6377bea11e17c7bfa4
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 3b0707aab13b..568d0c88a9d5 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4869,7 +4869,7 @@ let
       sha256 = "1v9pjb9idapjlc75p6h06kx7bi8zxhfgj93yxq1bn337kmyk1xdf";
     };
 
-    buildInputs = with self; [ configparser argparse ];
+    propagatedBuildInputs = with self; [ configparser argparse ];
 
     meta = with stdenv.lib; {
       description = "Yet Another Config Parser";
