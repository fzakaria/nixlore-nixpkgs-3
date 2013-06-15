From: "Christophe Raffalli" <raffalli@univ-savoie.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] upgrading pgf/tikz to 2.10
Date: Sat, 15 Jun 2013 07:12:19 +0000
Message-ID: <628.patch.f53c60c8bb48@nixpkgs.nixlore.dev>
In-Reply-To: <628@nixpkgs.nixlore.dev>
References: <628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/628/commits/f53c60c8bb4816ace3e7b2c1d3acedb4bd3b96ff
X-GitHub-Login: craff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/typesetting/tex/texlive/pgf.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/typesetting/tex/texlive/pgf.nix b/pkgs/tools/typesetting/tex/texlive/pgf.nix
index 61e2eb26c68a..14d1e8d76699 100644
--- a/pkgs/tools/typesetting/tex/texlive/pgf.nix
+++ b/pkgs/tools/typesetting/tex/texlive/pgf.nix
@@ -1,11 +1,12 @@
 args: with args;
 
+
 rec {
-  name = "texlive-pgf-2007";
+  name = "texlive-pgf-2010";
 
   src = fetchurl {
-    url = "mirror://sourceforge/pgf/pgf-2.00.tar.gz";
-    sha256 = "0j57niag4jb2k0iyrvjsannxljc3vkx0iag7zd35ilhiy4dh6264";
+    url = "mirror://debian/pool/main/p/pgf/pgf_2.10.orig.tar.gz";
+    sha256 = "087i0fya6z42wmw7xlj3kyi3bwjg0avpxb01v4xy7ycxnkk94834";
   };
 
   propagatedBuildInputs = [texLiveLatexXColor texLive];
