From: =?utf-8?q?Domen_Ko=C5=BEar?= <domen@dev.si>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/39] pythonPackages.clint: fix build
Date: Tue, 17 Nov 2015 10:53:24 +0000
Message-ID: <11086.patch.ec0f58b459d1@nixpkgs.nixlore.dev>
In-Reply-To: <11086@nixpkgs.nixlore.dev>
References: <11086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11086/commits/ec0f58b459d176b39dadf4fc22727bbc6bea298c
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 9a5e06ee5f87..4542470a08b5 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -16601,10 +16601,11 @@ let
     };
 
     checkPhase = ''
-      nosetests
+      ${python.interpreter} test_clint.py
     '';
 
-    buildInputs = with self; [ pillow nose_progressive nose mock blessings nose ];
+    buildInputs = with self; [ mock blessings nose nose_progressive ];
+    propagatedBuildInputs = with self; [ pillow blessings args ];
 
     meta = {
       maintainers = with maintainers; [ iElectric ];
