From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xmobar: tzdata patch
Date: Sun, 17 Nov 2019 03:05:34 +0000
Message-ID: <73510.rc347115902@nixpkgs.nixlore.dev>
In-Reply-To: <73510.patch.e168c9ae1eab@nixpkgs.nixlore.dev>
References: <73510@nixpkgs.nixlore.dev> <73510.patch.e168c9ae1eab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73510#discussion_r347115902
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-nix.nix b/pkgs/development/haskell-modules/configuration-nix.nix
> @@ -636,4 +636,9 @@ self: super: builtins.intersectAttrs super {
>    # need it during the build itself, too.
>    cairo = addBuildTool super.cairo self.buildHaskellPackages.gtk2hs-buildtools;
>    pango = disableHardening (addBuildTool super.pango self.buildHaskellPackages.gtk2hs-buildtools) ["fortify"];
> +
> +  # The DateZone xmobar plugin has the hardcoded path /usr/share/zoneinfo
> +  xmobar = overrideCabal super.xmobar (drv: {
> +    preConfigure = "sed -i -e s,/usr/share/zoneinfo,${pkgs.tzdata}/share/zoneinfo, src/Xmobar/Plugins/DateZone.hs";

It seems like in nixpkgs, people try to use `substituteInPlace` instead of `sed` directly.

Could you change this to use `substituteInPlace`?  If you grep through nixpkgs, you should be able to find a bunch of examples of it being used.
