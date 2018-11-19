From: "Jean-Paul Calderone" <exarkun@twistedmatrix.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Restore libgpgerror as a propagatedBuildInput
Date: Mon, 19 Nov 2018 00:05:44 +0000
Message-ID: <50649.patch.cba12a095f7c@nixpkgs.nixlore.dev>
In-Reply-To: <50649@nixpkgs.nixlore.dev>
References: <50649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50649/commits/cba12a095f7ca74a2885908aa886e67495397837
X-GitHub-Login: exarkun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

in case some dependencies require it
---
 pkgs/development/libraries/libksba/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/libraries/libksba/default.nix b/pkgs/development/libraries/libksba/default.nix
index 85f7994a877a..d48d89235d8d 100644
--- a/pkgs/development/libraries/libksba/default.nix
+++ b/pkgs/development/libraries/libksba/default.nix
@@ -11,6 +11,7 @@ stdenv.mkDerivation rec {
   outputs = [ "out" "dev" "info" ];
 
   buildInputs = [ gettext ];
+  propagatedBuildInputs = [ libgpgerror ];
   depsBuildBuild = [ buildPackages.stdenv.cc ];
 
   configureFlags = [ "--with-libgpg-error-prefix=${libgpgerror.dev}" ];
