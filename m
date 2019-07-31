From: "Changlin Li" <mail@changlinli.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/10] ls4: Fix indentation
Date: Wed, 31 Jul 2019 02:19:09 +0000
Message-ID: <65619.patch.3f0867963a50@nixpkgs.nixlore.dev>
In-Reply-To: <65619@nixpkgs.nixlore.dev>
References: <65619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65619/commits/3f0867963a501ec31eeb8ac3594dc6707b18d940
X-GitHub-Login: changlinli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/science/logic/ls4/default.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/applications/science/logic/ls4/default.nix b/pkgs/applications/science/logic/ls4/default.nix
index 51a0909c99e8..dde98d77ec4a 100644
--- a/pkgs/applications/science/logic/ls4/default.nix
+++ b/pkgs/applications/science/logic/ls4/default.nix
@@ -8,15 +8,15 @@
   buildInputs = [ zlib gcc ];
 
   preBuild = ''
-  cd core
-  # These object files were committed into the git repo, perhaps accidentally
-  rm -f aiger.o
-  rm -f aiger.o_32
-  gcc -g -O3 -c aiger.c
+    cd core
+    # These object files were committed into the git repo, perhaps accidentally
+    rm -f aiger.o
+    rm -f aiger.o_32
+    gcc -g -O3 -c aiger.c
   '';
 
   installPhase = ''
-  install -D ls4 $out/bin/ls4
+    install -D ls4 $out/bin/ls4
   '';
 
   src = fetchFromGitHub {
