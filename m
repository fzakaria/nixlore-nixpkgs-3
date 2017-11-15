From: "Graham Christensen" <graham@tumblr.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sharutils: simplify substituteInPlace syntax to be Nix 1.11.8 compatible
Date: Wed, 15 Nov 2017 00:10:45 +0000
Message-ID: <31676.patch.753f7be38d1b@nixpkgs.nixlore.dev>
In-Reply-To: <31676@nixpkgs.nixlore.dev>
References: <31676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31676/commits/753f7be38d1bc683a9330b6214f5731eebc656f0
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/archivers/sharutils/default.nix | 15 +++++++++++----
 1 file changed, 11 insertions(+), 4 deletions(-)

diff --git a/pkgs/tools/archivers/sharutils/default.nix b/pkgs/tools/archivers/sharutils/default.nix
index 11072fc28dea..9f161ac7525a 100644
--- a/pkgs/tools/archivers/sharutils/default.nix
+++ b/pkgs/tools/archivers/sharutils/default.nix
@@ -18,10 +18,17 @@ stdenv.mkDerivation rec {
   # that cause shar to just segfault. It isn't a problem on Linux because their sandbox
   # remaps /etc/passwd to a trivial file, but we can't do that on Darwin so I do this
   # instead. In this case, I pass in the very imaginative "submitter" as the submitter name
-  patchPhase = ''
-    substituteInPlace tests/shar-1 --replace '$''\{SHAR}' '$''\{SHAR} -s submitter'
-    substituteInPlace tests/shar-2 --replace '$''\{SHAR}' '$''\{SHAR} -s submitter'
-  '';
+
+  patchPhase = let
+      # This evaluates to a string containing:
+      #
+      #     substituteInPlace tests/shar-2 --replace '${SHAR}' '${SHAR} -s submitter'
+      #     substituteInPlace tests/shar-2 --replace '${SHAR}' '${SHAR} -s submitter'
+      shar_sub = "\${SHAR}";
+    in ''
+      substituteInPlace tests/shar-1 --replace '${shar_sub}' '${shar_sub} -s submitter'
+      substituteInPlace tests/shar-2 --replace '${shar_sub}' '${shar_sub} -s submitter'
+    '';
 
   doCheck = true;
 
