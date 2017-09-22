From: "Sophia-Gold" <Sophia-Gold@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: X Windows freezes on launch since upgrading to 17.03
Date: Fri, 22 Sep 2017 21:07:35 +0000
Message-ID: <29290.c331560850@nixpkgs.nixlore.dev>
In-Reply-To: <29290@nixpkgs.nixlore.dev>
References: <29290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29290#issuecomment-331560850
X-GitHub-Login: Sophia-Gold
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've ruled out a kernel issue. As mentioned, the build that successfully launches X Server has 4.9.6. All problematic builds have had the same subversion (not sure how to specify a patch version in my config) until I recently tried 4.14 to no effect. At least I know the information I was given on irc about Nix defaulting to the latest kernel version was inaccurate.

I also suspected it could be the same issue documented here: https://github.com/NixOS/nixpkgs/issues/23545 as I had `xmonad` `xmonad-contrib` and `xmonad-extras` declared both in `environment.systemPackages` and `windowManager.xmonad.extraPackages`. I deleted the former in my config as well as ~./.xmonad yet the issue persisted. I even tried commenting out everything related to xmonad in `services.xserver` for good measure.

Finally, as far as `org.freedesktop.PackageKit` I do get some warnings from it on my successful build on lines 1374, 1378, and 1379: https://gist.github.com/Sophia-Gold/00929dd4a77eaed4d8d92a465d4d084d. Afaik, PackageKit is unnecessary when using gnome with Nix and may be the culprit per here: https://github.com/NixOS/nixpkgs/issues/21230 since I'm still on Nix 1.11.9. However, I'm not aware how to disable it (or other freedesktop packages for that matter). Would `services.packagekit.enable = pkgs.lib.mkForce false` do it?

Alternatively, I wonder if issues with PackageKit were resolved with 1.2? It appears to have been stable for some time now (https://github.com/G-Node/nix/releases), but `nix-env upgrade` still leaves me with 1.11.6 for 16.09 or 1.11.9 if I call `nixos-rebuild switch` first to get 17.03.
