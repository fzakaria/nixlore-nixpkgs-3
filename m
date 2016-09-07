From: "Peter Hoeg" <peter@speartail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ledger-web: we have bundlerEnv, let us use it
Date: Wed, 07 Sep 2016 03:09:50 +0000
Message-ID: <18383.patch.222d08492798@nixpkgs.nixlore.dev>
In-Reply-To: <18383@nixpkgs.nixlore.dev>
References: <18383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18383/commits/222d08492798d535e7cd15f2d52418f2766f7145
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../office/ledger-web/default.nix             | 55 ++++++-------------
 1 file changed, 16 insertions(+), 39 deletions(-)

diff --git a/pkgs/applications/office/ledger-web/default.nix b/pkgs/applications/office/ledger-web/default.nix
index 95f91351a549..6be5ad525db4 100644
--- a/pkgs/applications/office/ledger-web/default.nix
+++ b/pkgs/applications/office/ledger-web/default.nix
@@ -1,48 +1,25 @@
-{ stdenv, lib, fetchFromGitHub, bundlerEnv, ruby
+{ lib, bundlerEnv, ruby
 , withPostgresql ? true, postgresql
 , withSqlite ? false, sqlite
 }:
 
-let
-  _name = "ledger-web";
-  cmd = "ledger_web";
+bundlerEnv rec {
+  name = "ledger-web-${version}";
 
-  env = bundlerEnv {
-    name = "${_name}-env";
-    inherit ruby;
-    gemfile = ./Gemfile;
-    lockfile = ./Gemfile.lock;
-    gemset = ./gemset.nix;
-    meta = with lib; {
-      homepage = https://github.com/peterkeen/ledger-web;
-      platforms = platforms.linux;
-      maintainers = [ peterhoeg ];
-      license = licenses.mit;
-    };
-  };
-
-in stdenv.mkDerivation rec {
-  name = "${_name}-${version}";
-  version = "1.5.2";
+  version = (import gemset).ledger_web.version;
+  inherit ruby;
+  gemfile = ./Gemfile;
+  lockfile = ./Gemfile.lock;
+  gemset = ./gemset.nix;
 
-  buildInputs = [ env ruby ]
-    ++ lib.optional withPostgresql postgresql
-    ++ lib.optional withSqlite sqlite;
+  buildInputs =    lib.optional withPostgresql postgresql
+                ++ lib.optional withSqlite sqlite;
 
-  src = fetchFromGitHub {
-    owner = "peterkeen";
-    repo = _name;
-    rev = "v${version}";
-    sha256 = "0an4d46h3pp7a8s96jl0dnw1imwdgnb2j474b9wrbidwc6cmfrm7";
+  meta = with lib; {
+    description = "A web frontend to the Ledger CLI tool";
+    homepage = https://github.com/peterkeen/ledger-web;
+    license = licenses.mit;
+    maintainers = with maintainers; [ peterhoeg ];
+    platforms = platforms.linux;
   };
-
-  dontStrip = true;
-
-  installPhase = ''
-    mkdir -p $out/bin
-
-    cp --no-preserve=mode -r lib $out
-
-    ln -s ${env}/bin/${cmd} $out/bin/${cmd}
-  '';
 }
