From: "Eric Seidel" <gridaphobe@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] dont need -liconv
Date: Thu, 05 Feb 2015 05:20:18 +0000
Message-ID: <6166.patch.472feaf53bec@nixpkgs.nixlore.dev>
In-Reply-To: <6166@nixpkgs.nixlore.dev>
References: <6166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6166/commits/472feaf53becef9cc0551babc44a1f5db3beed51
X-GitHub-Login: gridaphobe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/text/gnugrep/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/tools/text/gnugrep/default.nix b/pkgs/tools/text/gnugrep/default.nix
index 522a1a05ce92..0380d2d2467b 100644
--- a/pkgs/tools/text/gnugrep/default.nix
+++ b/pkgs/tools/text/gnugrep/default.nix
@@ -12,8 +12,6 @@ stdenv.mkDerivation {
 
   buildInputs = [ pcre libiconv ];
 
-  NIX_LDFLAGS = "-L${libiconv}/lib -liconv";
-
   doCheck = !stdenv.isDarwin;
 
   # On Mac OS X, force use of mkdir -p, since Grep's fallback
