From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Glamor doesn't work
Date: Tue, 29 Mar 2016 07:39:41 +0000
Message-ID: <14286.c202761929@nixpkgs.nixlore.dev>
In-Reply-To: <14286@nixpkgs.nixlore.dev>
References: <14286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14286#issuecomment-202761929
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems using "intel" driver doesn't add the module by default, and specifying the option changes nothing about that (only "intel-testing").

Can you try this patch? [My earlier comment](https://github.com/NixOS/nixpkgs/pull/1969#issuecomment-38480314) suggests this kind of setup had been tested with intel.

``` diff
diff --git a/nixos/modules/services/x11/xserver.nix b/nixos/modules/services/x11/xserver.nix
index 0fcea6c..4715c51 100644
--- a/nixos/modules/services/x11/xserver.nix
+++ b/nixos/modules/services/x11/xserver.nix
@@ -15,7 +15,7 @@ let
   knownVideoDrivers = {
     virtualbox   = { modules = [ kernelPackages.virtualboxGuestAdditions ]; driverName = "vboxvideo"; };
     ati = { modules = [ pkgs.xorg.xf86videoati pkgs.xorg.glamoregl ]; };
-    intel-testing = { modules = with pkgs.xorg; [ xf86videointel-testing glamoregl ]; driverName = "intel"; };
+    intel = { modules = with pkgs.xorg; [ xf86videointel glamoregl ]; };
   };

   fontsForXServer =
```
