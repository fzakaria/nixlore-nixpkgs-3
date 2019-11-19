From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Add checkPhase
Date: Tue, 19 Nov 2019 18:23:09 +0000
Message-ID: <73777.patch.d9935b1f717a@nixpkgs.nixlore.dev>
In-Reply-To: <73777@nixpkgs.nixlore.dev>
References: <73777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73777/commits/d9935b1f717a440d810265396675c0474153d062
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-Authored-By: Jon <jonringer@users.noreply.github.com>
---
 pkgs/tools/misc/brotab/default.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/misc/brotab/default.nix b/pkgs/tools/misc/brotab/default.nix
index b109c0ad50cb..2b6274c631da 100644
--- a/pkgs/tools/misc/brotab/default.nix
+++ b/pkgs/tools/misc/brotab/default.nix
@@ -19,6 +19,11 @@ python.pkgs.buildPythonApplication rec {
     psutil
   ];
 
+  # test_integration.py requires Chrome browser session
+  checkPhase = ''
+    ${python.interpreter} -m unittest brotab/tests/test_{brotab,utils}.py
+  '';
+  
   meta = with lib; {
     homepage = "https://github.com/balta2ar/brotab";
     description = "Control your browser's tabs from the command line";
@@ -26,4 +31,3 @@ python.pkgs.buildPythonApplication rec {
     maintainers = with maintainers; [ doronbehar ];
   };
 }
-
