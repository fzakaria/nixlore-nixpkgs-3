From: "wkennington" <wkennington@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Staging merge
Date: Wed, 15 Jul 2015 22:11:20 +0000
Message-ID: <8844.c121764714@nixpkgs.nixlore.dev>
In-Reply-To: <8844@nixpkgs.nixlore.dev>
References: <8844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8844#issuecomment-121764714
X-GitHub-Login: wkennington
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, lightdm was relying on per-package loaders.cache so this change broke
the nixos config. I'm currently testing the following fix.

diff --git a/nixos/modules/services/x11/display-managers/lightdm.nix
b/nixos/modules/services/x11/display-managers/lightdm.nix
index d05edab..bc8f478 100644
--- a/nixos/modules/services/x11/display-managers/lightdm.nix
+++ b/nixos/modules/services/x11/display-managers/lightdm.nix
@@ -33,7 +33,7 @@ let
       makeWrapper ${pkgs.lightdm_gtk_greeter}/sbin/lightdm-gtk-greeter \
         $out/greeter \
         --prefix PATH : "${pkgs.glibc}/bin" \
-        --set GDK_PIXBUF_MODULE_FILE "$(find ${theme} -name
  loaders.cache)" \
-        --set GDK_PIXBUF_MODULE_FILE
  "${pkgs.gdk_pixbuf}/lib/gdk-pixbuf-2.0/2.10.0/loaders.cache" \
       --set GTK_PATH "${theme}:${pkgs.gtk3}" \
       --set GTK_EXE_PREFIX "${theme}" \
       --set GTK_DATA_PREFIX "${theme}" \

On Wed, Jul 15, 2015 at 2:53 PM Vladimír Čunát notifications@github.com
wrote:

> Don't merge yet, as there are some problems during runtime, e.g.
> http://sprunge.us/XRJJ (from IRC). Maybe due to 4982143
> https://github.com/NixOS/nixpkgs/commit/49821433242c4f44cff038a039ead3bc9741fbf1.
> 
> —
> Reply to this email directly or view it on GitHub
> https://github.com/NixOS/nixpkgs/issues/8844#issuecomment-121760985.
