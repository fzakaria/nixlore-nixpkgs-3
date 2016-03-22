From: "wengxt" <wengxt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fcitx input method do not work on unstable and 16.03
Date: Tue, 22 Mar 2016 16:00:52 +0000
Message-ID: <14019.c199880688@nixpkgs.nixlore.dev>
In-Reply-To: <14019@nixpkgs.nixlore.dev>
References: <14019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14019#issuecomment-199880688
X-GitHub-Login: wengxt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi all, I'm current main developer of fcitx.

I'd just like to provides some of my knowledge here.

The immodules.cache file is a file that let gtk to find im module plugins. Without it, or outdated immodules.cache file will make gtk unable to find newly installed im modules.

Currently, it's being generated at https://github.com/NixOS/nixpkgs/blob/1a4ab04e298077185dd32d4594825b6e92f60a4e/pkgs/development/libraries/gtk%2B/2.x.nix#L43

But this is wrong for NixOS becauses nix provides read-only package. The file cannot be updated after you install any new im modules.

My theory for people who doesn't have this problem is that they build gtk after having fcitx immodule installed, thus this file is accidentally get updated by rebuilding.

The GTK_IM_MODULE_FILE mentioned about is just a temporarily workaround for him. Because gtk2 and gtk3 shares the same environment variable but they need to point to different file, so this env var can not be considered as a long term solution.

To me, the correct solution is to move this file out of the package, and update it upon install any new gtk im module. Though I have no knowledge what's the right way to implement it in nix package. May be some patch is needed to change the path to this file it currently resides in $libdir of gtk.
