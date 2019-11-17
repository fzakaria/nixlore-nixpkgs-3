From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xmobar: tzdata patch
Date: Sun, 17 Nov 2019 08:14:02 +0000
Message-ID: <73510.rc347123092@nixpkgs.nixlore.dev>
In-Reply-To: <73510.patch.e168c9ae1eab@nixpkgs.nixlore.dev>
References: <73510@nixpkgs.nixlore.dev> <73510.patch.e168c9ae1eab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73510#discussion_r347123092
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

Thanks for submitting the fix upstream!

Please edit this comment to link to https://github.com/jaor/xmobar/pull/411 so that the nixpkgs haskell maintainers know when this can be removed.

(Or you could just close this PR and wait for an upstream release to fix this problem...)
