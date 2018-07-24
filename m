From: "Yannik Sander" <me@ysndr.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] include gtk3 to fix atom's path such that file open dialogs wont cause atom to crash due to missing GIO files
Date: Tue, 24 Jul 2018 23:21:30 +0000
Message-ID: <44067.patch.9f4cb18ea9c6@nixpkgs.nixlore.dev>
In-Reply-To: <44067@nixpkgs.nixlore.dev>
References: <44067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44067/commits/9f4cb18ea9c6b95668d735338b501f3621a5d021
X-GitHub-Login: ysndr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/atom/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/atom/default.nix b/pkgs/applications/editors/atom/default.nix
index 4078efa6783b..210e10592bb3 100644
--- a/pkgs/applications/editors/atom/default.nix
+++ b/pkgs/applications/editors/atom/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, pkgs, fetchurl, makeWrapper, gvfs, atomEnv}:
+{ stdenv, pkgs, fetchurl, makeWrapper, gvfs, gtk3, atomEnv}:
 
 let
   common = pname: {version, sha256}: stdenv.mkDerivation rec {
@@ -24,7 +24,9 @@ let
       sed -i "s/${pname})/.${pname}-wrapped)/" $out/bin/${pname}
       # sed -i "s/'${pname}'/'.${pname}-wrapped'/" $out/bin/${pname}
       wrapProgram $out/bin/${pname} \
-        --prefix "PATH" : "${gvfs}/bin"
+        --prefix "PATH" : "${gvfs}/bin" \
+        --suffix "XDG_DATA_DIRS" : "${gtk3}/share/gsettings-schemas/${gtk3.name}/";
+
 
       fixupPhase
 
