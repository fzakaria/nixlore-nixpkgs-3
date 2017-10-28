From: "Ben Gamari" <ben@smart-cactus.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 052/100] swig: Enable cross-compilation
Date: Sat, 28 Oct 2017 00:07:07 +0000
Message-ID: <30882.patch.f84780d7875e@nixpkgs.nixlore.dev>
In-Reply-To: <30882@nixpkgs.nixlore.dev>
References: <30882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30882/commits/f84780d7875e47232907be08ff1120b490890799
X-GitHub-Login: bgamari
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/misc/swig/2.x.nix | 7 ++++---
 pkgs/development/tools/misc/swig/3.x.nix | 4 ++--
 2 files changed, 6 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/tools/misc/swig/2.x.nix b/pkgs/development/tools/misc/swig/2.x.nix
index cf7573de45bc..bf0730362c35 100644
--- a/pkgs/development/tools/misc/swig/2.x.nix
+++ b/pkgs/development/tools/misc/swig/2.x.nix
@@ -11,10 +11,11 @@ stdenv.mkDerivation rec {
     sha256 = "0khm9gh5pczfcihr0pbicaicc4v9kjm5ip2alvkhmbb3ga6njkcm";
   };
 
-  nativeBuildInputs = [ autoreconfHook bison ];
-  buildInputs = [ pcre ];
+  # Configure needs to the pcre-config script
+  nativeBuildInputs = [ autoreconfHook bison pcre.crossDrv.dev ];
+  buildInputs = [ pcre.crossDrv ];
 
-  configureFlags = "--without-tcl";
+  configureFlags = "--without-tcl --with-pcre=${lib.getLib pcre}";
 
   postPatch = ''
     # Disable ccache documentation as it need yodl
diff --git a/pkgs/development/tools/misc/swig/3.x.nix b/pkgs/development/tools/misc/swig/3.x.nix
index a32a3bacae81..01ea950b702b 100644
--- a/pkgs/development/tools/misc/swig/3.x.nix
+++ b/pkgs/development/tools/misc/swig/3.x.nix
@@ -12,9 +12,9 @@ stdenv.mkDerivation rec {
   };
 
   nativeBuildInputs = [ autoreconfHook bison ];
-  buildInputs = [ pcre ];
+  buildInputs = [ pcre pcre.dev ];
 
-  configureFlags = "--without-tcl";
+  configureFlags = "--without-tcl --with-pcre=${lib.getLib pcre}";
 
   postPatch = ''
     # Disable ccache documentation as it need yodl
