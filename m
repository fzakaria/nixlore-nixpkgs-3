From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] atom: gsettings_desktop_schemas is already set by wrapGAppsHook
Date: Tue, 24 Jul 2018 23:21:32 +0000
Message-ID: <44067.patch.809784ff3afc@nixpkgs.nixlore.dev>
In-Reply-To: <44067@nixpkgs.nixlore.dev>
References: <44067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44067/commits/809784ff3afc3780fa1978067300dac5504137ba
X-GitHub-Login: ysndr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/atom/default.nix | 5 -----
 1 file changed, 5 deletions(-)

diff --git a/pkgs/applications/editors/atom/default.nix b/pkgs/applications/editors/atom/default.nix
index 96e04ff0c175..43b9d16a6415 100644
--- a/pkgs/applications/editors/atom/default.nix
+++ b/pkgs/applications/editors/atom/default.nix
@@ -19,7 +19,6 @@ let
     preFixup = ''
       gappsWrapperArgs+=(
         --prefix "PATH" : "${gvfs}/bin" \
-        --suffix "XDG_DATA_DIRS" : "${gsettings_desktop_schemas}/share/gsettings-schemas/${gsettings_desktop_schemas.name}"
       )
     '';
 
@@ -32,10 +31,6 @@ let
       rm -r $out/share/lintian
       rm -r $out/usr/
       sed -i "s/${pname})/.${pname}-wrapped)/" $out/bin/${pname}
-      # sed -i "s/'${pname}'/'.${pname}-wrapped'/" $out/bin/${pname}
-      #wrapProgram $out/bin/${pname} \
-      #  --prefix "PATH" : "${gvfs}/bin"
-
 
       fixupPhase
 
