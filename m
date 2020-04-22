From: =?utf-8?q?Isma=C3=ABl_Bouya?= <ismael.bouya@normalesup.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/texlive: Fix texlive pstricks
Date: Wed, 22 Apr 2020 00:08:00 +0000
Message-ID: <85733.patch.cf540be4bc79@nixpkgs.nixlore.dev>
In-Reply-To: <85733@nixpkgs.nixlore.dev>
References: <85733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85733/commits/cf540be4bc79b932da91e49c79be9130c46788c2
X-GitHub-Login: immae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/typesetting/tex/texlive/bin.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/tools/typesetting/tex/texlive/bin.nix b/pkgs/tools/typesetting/tex/texlive/bin.nix
index fc3c5b324804..6c2a901f6b1d 100644
--- a/pkgs/tools/typesetting/tex/texlive/bin.nix
+++ b/pkgs/tools/typesetting/tex/texlive/bin.nix
@@ -277,6 +277,11 @@ dvisvgm = stdenv.mkDerivation {
       stripLen = 1;
       extraPrefix = "texk/dvisvgm/dvisvgm-src/";
     })
+    # Needed for ghostscript>=9.50
+    (fetchpatch {
+      url = "https://github.com/TeX-Live/texlive-source/commit/ebe96188a9699053cc134084f311b876b18bdb58.patch";
+      sha256 = "09km2zqja07sxjkbv9l0kwx9yrmbfv09gp79fz7w7f77lmvyd235";
+    })
   ];
 
   nativeBuildInputs = [ pkgconfig ];
