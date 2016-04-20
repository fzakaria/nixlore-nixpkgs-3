From: "Eric Merritt" <eric@merritt.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/12] hex2nix: 0.0.3 -> 0.0.5
Date: Wed, 20 Apr 2016 21:11:24 +0000
Message-ID: <14858.patch.b26ecaf3caf0@nixpkgs.nixlore.dev>
In-Reply-To: <14858@nixpkgs.nixlore.dev>
References: <14858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14858/commits/b26ecaf3caf0c3ad5d36f832b76e7e7a3d801897
X-GitHub-Login: ericbmerritt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/erlang/hex2nix/default.nix | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/tools/erlang/hex2nix/default.nix b/pkgs/development/tools/erlang/hex2nix/default.nix
index e7d237cfea22..982bda41cde5 100644
--- a/pkgs/development/tools/erlang/hex2nix/default.nix
+++ b/pkgs/development/tools/erlang/hex2nix/default.nix
@@ -2,16 +2,16 @@
 
 buildRebar3 rec {
     name = "hex2nix";
-    version = "0.0.3";
+    version = "0.0.5";
 
     src = fetchFromGitHub {
-         owner = "erlang-nix";
-         repo = "hex2nix";
-         rev = "${version}";
-         sha256 = "1snlcb60al7fz3z4c4rqrb9gqdyihyhsrr90n40v9rdm98csry3k";
-     };
+      owner = "erlang-nix";
+      repo = "hex2nix";
+      rev = "${version}";
+      sha256 = "07bk18nib4xms8q1i4sv53drvlyllm47map4c95669lsh0j08sax";
+    };
 
-    erlangDeps = [ ibrowse jsx erlware_commons getopt ];
+    beamDeps = [ ibrowse jsx erlware_commons getopt ];
 
     DEBUG=1;
 
