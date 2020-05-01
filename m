From: "Michael Lingelbach" <m.j.lbach@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] missing semicolon
Date: Fri, 01 May 2020 09:36:47 +0000
Message-ID: <86453.patch.3e9120218d16@nixpkgs.nixlore.dev>
In-Reply-To: <86453@nixpkgs.nixlore.dev>
References: <86453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86453/commits/3e9120218d1606710875dcbc9a88b1862b9b39b1
X-GitHub-Login: mjlbach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/ray/default.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/ray/default.nix b/pkgs/development/python-modules/ray/default.nix
index dc0f359a4650..d7dc3dd2b6f9 100644
--- a/pkgs/development/python-modules/ray/default.nix
+++ b/pkgs/development/python-modules/ray/default.nix
@@ -50,8 +50,6 @@ buildPythonPackage {
     license = licenses.asl20;
     maintainers = with maintainers; [ mjlbach ];
     platforms = [ "x86_64-linux" ];
-    # Python 2.7 build uses different string encoding.
-    # See https://github.com/NixOS/nixpkgs/pull/37044#issuecomment-373452253
-    broken = stdenv.isDarwin
+    broken = stdenv.isDarwin;
   };
 }
