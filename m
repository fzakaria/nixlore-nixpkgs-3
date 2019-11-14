From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] wxGTK: use GTK 3 by default
Date: Thu, 14 Nov 2019 06:22:30 +0000
Message-ID: <73145.c553743963@nixpkgs.nixlore.dev>
In-Reply-To: <73145@nixpkgs.nixlore.dev>
References: <73145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73145#issuecomment-553743963
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think that is everything except for `golly-beta`. The only packages left using wxGTK with GTK 2 are `dolphinEmu` and `rigsofrods`. Both will be fixed next time there is a new upstream release.

In the case of `rigsofrods`, I am experimenting with packaging 0.4.8rc5, which supports GTK 3 and seems to be considered stable by the upstream project. They appear to be planning to switch to a date based versioning scheme and make more frequent releases (https://github.com/RigsOfRods/rigs-of-rods/issues/2415), although I'm not a fan of their choice to automatically set the version to the build date (https://github.com/RigsOfRods/rigs-of-rods/pull/2422). The version currently packaged has some visual bugs (ground textures not rendering) that make many maps almost unplayable, and the problems are even worse with the latest version. These bugs are due to some kind of build issue, but I haven't figured it out yet. If I solve this problem, I will make a separate PR.

I modified some of @Evils-Devils commits to take into account @worldofpeace's comment [here](https://github.com/Evils-Devils/nixpkgs/commit/d4c98c9cc445a9857a030b2a8ce2b6d11efb3665#r35902933). I don't know much about GNOME packaging, and adding different GNOME packages as dependencies does not seem to have much effect on the non-NixOS system I am using for testing, so I would like someone to review them. I did notice that using `wrapGAppsHook` causes the applications to not respect my theme choice.

I would like to remove `golly-beta` if possible, but I don't know there is a reason to keep it. cc @7c6f434c, who added it.

I am also ccing the maintainers of all packages I touched who were not automatically requested for review by ofborg:
prusa-slicer: @thorstenweber83
slade-git: @ertes
rigsofrods: @7c6f434c 
poedit: @bignaux
