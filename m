From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: BroadBand (Service prvider) info not available from network manager (modem/lte/gsm)
Date: Tue, 31 Jul 2018 18:46:48 +0000
Message-ID: <44253.c409327537@nixpkgs.nixlore.dev>
In-Reply-To: <44253@nixpkgs.nixlore.dev>
References: <44253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/44253#issuecomment-409327537
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like this got broken when the package was switched to meson in https://github.com/NixOS/nixpkgs/pull/43087. The following change would fix it:

```patch
--- a/pkgs/tools/networking/network-manager/applet.nix
+++ b/pkgs/tools/networking/network-manager/applet.nix
@@ -43,8 +43,8 @@
     hicolor-icon-theme
   ];
 
-  NIX_CFLAGS = [
-    ''-DMOBILE_BROADBAND_PROVIDER_INFO=\"${mobile-broadband-provider-info}/share/mobile-broadband-provider-info/serviceproviders.xml\"''
+  NIX_CFLAGS_COMPILE = [
+    ''-DMOBILE_BROADBAND_PROVIDER_INFO="${mobile-broadband-provider-info}/share/mobile-broadband-provider-info/serviceproviders.xml"''
   ];
 
   postPatch = ''
```

However, this will not work in the newer nm-applet versions due to the following upstream change:
 https://gitlab.gnome.org/GNOME/network-manager-applet/commit/1f6331b2192eff72e4209eb063f244adcf3f0a5b. Opened an upstream issue: https://gitlab.gnome.org/GNOME/network-manager-applet/issues/14
