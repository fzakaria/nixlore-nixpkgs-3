From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zotero can't open pdf/open links
Date: Tue, 30 Oct 2018 22:00:48 +0000
Message-ID: <48814.c434485918@nixpkgs.nixlore.dev>
In-Reply-To: <48814@nixpkgs.nixlore.dev>
References: <48814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/48814#issuecomment-434485918
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

regarding the URL opening issue, thebig problem with `zotero` is that it seems to love hardcoding things into `/usr/bin`, so the easiest workaround is to add all of the needed things into our artificial FHS environment:

``` patch
diff --git a/pkgs/applications/office/zotero/default.nix b/pkgs/applications/office/zotero/default.nix
index b070958b756..29172bff28e 100644
--- a/pkgs/applications/office/zotero/default.nix
+++ b/pkgs/applications/office/zotero/default.nix
@@ -1,7 +1,7 @@
 { stdenv, fetchurl, buildFHSUserEnv, makeDesktopItem, runCommand, bash, wrapGAppsHook, gsettings-desktop-schemas, gtk3, gnome3 }:
 
 let
-version = "5.0.35.1";
+version = "5.0.57";
 meta = with stdenv.lib; {
   homepage = https://www.zotero.org;
   description = "Collect, organize, cite, and share your research sources";
@@ -15,7 +15,7 @@ zoteroSrc = stdenv.mkDerivation rec {
 
   src = fetchurl {
     url = "https://download.zotero.org/client/release/${version}/Zotero-${version}_linux-x86_64.tar.bz2";
-    sha256 = "0d2imvp84svllrnja1dl4nldp634z632g5xkm2q9v7j3dwbzw1hw";
+    sha256 = "030x780cz178wrd2q75yzibcz9wnxxyb12bblvcjpdsjrd09d5ij";
   };
 
   buildInputs= [ wrapGAppsHook gsettings-desktop-schemas gtk3 gnome3.adwaita-icon-theme gnome3.dconf ];
@@ -34,7 +34,7 @@ fhsEnv = buildFHSUserEnv {
   targetPkgs = pkgs: with pkgs; with xorg; [
     gtk3 dbus-glib
     libXt nss
-    libX11
+    libX11 xdg_utils coreutils firefox which
   ];
 };
```

But the question is if the can't provide a better solution, we shouldn't force folks to use firefox,but $BROWSER in general, however we can't add all browsers into the FHS closure and I'm currently not sure whatto do about this, but such a patch may solve at least your issues :)
