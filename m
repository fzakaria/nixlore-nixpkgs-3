From: "Kevin Quick" <quick@sparq.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Add kquick to maintainers and set as maintainer for abc library.
Date: Fri, 07 Jul 2017 04:49:59 +0000
Message-ID: <27198.patch.07b2f752ebf8@nixpkgs.nixlore.dev>
In-Reply-To: <27198@nixpkgs.nixlore.dev>
References: <27198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27198/commits/07b2f752ebf8019aaddb9e5c8daaf839fabb524e
X-GitHub-Login: kquick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/maintainers.nix                            | 1 +
 pkgs/applications/science/logic/abc/libabc.nix | 2 +-
 2 files changed, 2 insertions(+), 1 deletion(-)

diff --git a/lib/maintainers.nix b/lib/maintainers.nix
index 69bb69c8e201..9fe54c4aa259 100644
--- a/lib/maintainers.nix
+++ b/lib/maintainers.nix
@@ -286,6 +286,7 @@
   knedlsepp = "Josef Kemetmüller <josef.kemetmueller@gmail.com>";
   koral = "Koral <koral@mailoo.org>";
   kovirobi = "Kovacsics Robert <kovirobi@gmail.com>";
+  kquick = "Kevin Quick <quick@sparq.org>";
   kragniz = "Louis Taylor <louis@kragniz.eu>";
   kristoff3r = "Kristoffer Søholm <k.soeholm@gmail.com>";
   ktosiek = "Tomasz Kontusz <tomasz.kontusz@gmail.com>";
diff --git a/pkgs/applications/science/logic/abc/libabc.nix b/pkgs/applications/science/logic/abc/libabc.nix
index 8a92da2b0090..b33ef737d979 100644
--- a/pkgs/applications/science/logic/abc/libabc.nix
+++ b/pkgs/applications/science/logic/abc/libabc.nix
@@ -30,6 +30,6 @@ stdenv.mkDerivation rec {
     homepage    = "https://people.eecs.berkeley.edu/~alanmi/abc/abc.htm";
     license     = stdenv.lib.licenses.mit;
     platforms   = stdenv.lib.platforms.unix;
-    maintainers = [ ];
+    maintainers = [ stdenv.lib.maintainers.kquick ];
   };
 }
