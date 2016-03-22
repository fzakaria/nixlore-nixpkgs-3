From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fcitx input method do not work on unstable and 16.03
Date: Tue, 22 Mar 2016 18:43:31 +0000
Message-ID: <14019.c199957556@nixpkgs.nixlore.dev>
In-Reply-To: <14019@nixpkgs.nixlore.dev>
References: <14019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14019#issuecomment-199957556
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> My theory for people who doesn't have this problem is that they build gtk after having fcitx immodule installed, thus this file is accidentally get updated by rebuilding.

That is not possible in Nix; each build is completely isolated. I don't have this problem with ibus, but I also have the XIM method enabled, which is probably why it works.

> The GTK_IM_MODULE_FILE mentioned about is just a temporarily workaround for him. Because gtk2 and gtk3 shares the same environment variable but they need to point to different file, so this env var can not be considered as a long term solution.

This is not a big problem. It is already not possible to use GTK2 and GTK3 at the same time from Nix.

> To me, the correct solution is to move this file out of the package, and update it upon install any new gtk im module. Though I have no knowledge what's the right way to implement it in nix package. May be some patch is needed to change the path to this file it currently resides in $libdir of gtk.

Yes, we could patch GTK to look for this cache file under `/var` somewhere. (This is the only mutable path in Nix.) In fact, we should do this for all the other types of GTK cache file. Unfortunately, this will only work for our users on NixOS, but users on other operating systems should use their own OS's input methods.
