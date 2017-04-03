From: "Mounium" <Mounium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnome3 improvements
Date: Mon, 03 Apr 2017 15:16:13 +0000
Message-ID: <247.c291174590@nixpkgs.nixlore.dev>
In-Reply-To: <247@nixpkgs.nixlore.dev>
References: <247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/247#issuecomment-291174590
X-GitHub-Login: Mounium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe that solving https://github.com/NixOS/nixpkgs/issues/12757 _(gnome's activity tab doesn't contain freshly installed apps until new login)_ could be achieved by https://github.com/NixOS/nixpkgs/issues/3033   , namely setting correct dates on the .nix-profile/share folder's symbolic links (and possibly elsewhere as well), because after a bit of digging into the source codes of Gnome-shell, -menu and even glib I couldn't find anything hardcoded that wouldn't be compatible with NixOS's uniqe folder structure, the only necessity is the correct usage of XDG variables _(and under Gnome-shell XDG_DATA_DIRS is already filled with the themes icons' source folders as well as with the user's .nix-profile/share, which contains the newly installed apps' .desktop files)_. 

Unfortunately I am not versed in the inner workings of NixOS, and am not sure whether modifying dates inside .nix-profile would go against the NixOS philosophy, but considering that they are only symlinks, maybe they can contain the time of install.. Also, I am not good with the Nix language so I'm afraid I can't help (and probably for the better) with the actual issue..
