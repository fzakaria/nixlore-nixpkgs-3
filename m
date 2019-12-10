From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sway: refactor with a wrapper
Date: Tue, 10 Dec 2019 21:05:12 +0000
Message-ID: <75247.rc356276585@nixpkgs.nixlore.dev>
In-Reply-To: <75247.patch.d467c59825b9@nixpkgs.nixlore.dev>
References: <75247@nixpkgs.nixlore.dev> <75247.patch.d467c59825b9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75247#discussion_r356276585
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -19348,7 +19348,10 @@ in
>  
>    wlroots = callPackage ../development/libraries/wlroots { };
>  
> -  sway = callPackage ../applications/window-managers/sway { };
> +  sway-unwrapped = callPackage ../applications/window-managers/sway { };
> +  sway = callPackage ../applications/window-managers/sway {

I think what I meant was that `sway` would take `sway-unwrapped` as input/dependency and add a wrapper around `bin/sway`. This would have the advantage that one can customize the wrapper without having to rebuild Sway (it doesn't take very long, but I think it would be nice to avoid this).

(Edit: Not sure how often we use this approach but I think the Firefox and Chromium packages use(d) something like this. Searching for `unwrapped` in `pkgs/top-level/all-packages.nix` might yield a couple of examples.)

I'm not totally sure but I think it would be best if we also move the wrapping for `swaybg` here and the functionality from the NixOS module as well (-> we would have only one wrapper instead of 2-3 and non-NixOS users could also use part of the functionality of the NixOS module, like the D-BUS part).
