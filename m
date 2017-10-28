From: "Ben Gamari" <ben@smart-cactus.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 058/100] swig3: Enable cross-compilation
Date: Sat, 28 Oct 2017 00:07:13 +0000
Message-ID: <30882.patch.d01c7eee4c46@nixpkgs.nixlore.dev>
In-Reply-To: <30882@nixpkgs.nixlore.dev>
References: <30882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30882/commits/d01c7eee4c46d9c94fe0ba0795e9904cf804089d
X-GitHub-Login: bgamari
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems that I didn't end up needing this, but it builds nevertheless.
---
 pkgs/development/tools/misc/swig/3.x.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/misc/swig/3.x.nix b/pkgs/development/tools/misc/swig/3.x.nix
index 01ea950b702b..ec5a5a43c233 100644
--- a/pkgs/development/tools/misc/swig/3.x.nix
+++ b/pkgs/development/tools/misc/swig/3.x.nix
@@ -11,8 +11,8 @@ stdenv.mkDerivation rec {
     sha256 = "1wyffskbkzj5zyhjnnpip80xzsjcr3p0q5486z3wdwabnysnhn8n";
   };
 
-  nativeBuildInputs = [ autoreconfHook bison ];
-  buildInputs = [ pcre pcre.dev ];
+  nativeBuildInputs = [ autoreconfHook bison pcre.dev ];
+  buildInputs = [ pcre ];
 
   configureFlags = "--without-tcl --with-pcre=${lib.getLib pcre}";
 
