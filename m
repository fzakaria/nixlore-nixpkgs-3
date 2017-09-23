From: "vyp" <vyp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: X Windows freezes on launch since upgrading to 17.03
Date: Sat, 23 Sep 2017 04:22:15 +0000
Message-ID: <29290.c331609568@nixpkgs.nixlore.dev>
In-Reply-To: <29290@nixpkgs.nixlore.dev>
References: <29290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29290#issuecomment-331609568
X-GitHub-Login: vyp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes so right now the linux kernel version is set to 4.9 (the first line in this snippet):

https://github.com/NixOS/nixpkgs/blob/5f0a7cded718d0092229ba078cb7f0f7733bf636/pkgs/top-level/all-packages.nix#L12473-L12478

And using `linuxPackages_latest` gets you 4.13, which is the latest stable release of linux right now. But of course, what these attributes are actually set to on an installation may be different depending on the NixOS version, since that means a different `nixpkgs` version.

And yeah, if not even just a plain X session works, it's probably not to do with xmonad (but fair, I know you're just documenting what you've tried).

> However, I'm not aware how to disable it (or other freedesktop packages for that matter). Would `services.packagekit.enable = pkgs.lib.mkForce false` do it?

I don't know how to disable it, but looking at https://gist.github.com/Sophia-Gold/31d56817b0300cebbc2fbcd6de4e64fa#file-journalctl-gdm-gnome3-xmonad-L1414 again (I missed this before), it seems to be a gnome thing ("`.gnome-shell-wr`")? My `journalctl` doesn't seem to mention `org.freedesktop.packagekit` anywhere either when I use X with just the herbstluftwm window manager. So it seems like it's probably not the issue then. And even then, looking at its description on wikipedia, it seems pretty useless to Nix (seems to be some sort of front end for package managers, in which none of the backends mention Nix), so it would seem harmless even if it cannot work. But of course you can try that!

> Alternatively, I wonder if issues with PackageKit were resolved with 1.2? It appears to have been stable for some time now (https://github.com/G-Node/nix/releases), but `nix-env upgrade` still leaves me with 1.11.6 for 16.09 or 1.11.9 if I call `nixos-rebuild switch` first to get 17.03.

I'm assuming you meant 1.12 not 1.2, and https://github.com/NixOS/nix not the neuroscience information exchange format! :stuck_out_tongue_closed_eyes:

But I don't think Nix 1.12 has been released yet. I don't know how to upgrade Nix the package manger itself (it just seems gets upgraded automatically with the rest of the distribution for me), but are you sure it's `nix-env upgrade` and not `nix-env --upgrade`? But in any case I think the latest release of Nix is only 1.11.15, and as I said above, packagekit is probably not the issue if it's a gnome thing (sorry for mentioning it initially).
