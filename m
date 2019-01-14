From: "Austin Seipp" <aseipp@pobox.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 080/100] icestorm: minor cleanup with pythonPkg.interpreter [NFC]
Date: Mon, 14 Jan 2019 13:45:46 +0000
Message-ID: <53942.patch.aa309953edf4@nixpkgs.nixlore.dev>
In-Reply-To: <53942@nixpkgs.nixlore.dev>
References: <53942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53942/commits/aa309953edf436f1e97445546ca886d0f4f7e0dc
X-GitHub-Login: voobscout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Suggested cleanup by @dotlambda. See:

  https://github.com/NixOS/nixpkgs/commit/18839e1cc1a0c2ee787a8990809141cf43e1848c#commitcomment-31917295

Signed-off-by: Austin Seipp <aseipp@pobox.com>
---
 pkgs/development/tools/icestorm/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/icestorm/default.nix b/pkgs/development/tools/icestorm/default.nix
index 0d96ec02c4ca..5cec122950f0 100644
--- a/pkgs/development/tools/icestorm/default.nix
+++ b/pkgs/development/tools/icestorm/default.nix
@@ -6,7 +6,7 @@
 let
   pypyCompatible = stdenv.isx86_64; /* pypy3 seems broken on i686 */
   pythonPkg      = if pypyCompatible then pypy3 else python3;
-  pythonInterp   = if pypyCompatible then "pypy3" else "python3";
+  pythonInterp   = pythonPkg.interpreter;
 in
 
 stdenv.mkDerivation rec {
@@ -41,7 +41,7 @@ stdenv.mkDerivation rec {
 
     for x in $(find . -type f -iname '*.py'); do
       substituteInPlace "$x" \
-        --replace '/usr/bin/env python3' '${pythonPkg}/bin/${pythonInterp}'
+        --replace '/usr/bin/env python3' '${pythonInterp}'
     done
   '';
 
