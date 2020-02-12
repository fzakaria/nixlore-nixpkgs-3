From: "brcha" <brcha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vscode: integrate vscode with libdbusmenu
Date: Wed, 12 Feb 2020 01:08:28 +0000
Message-ID: <65680.c584961941@nixpkgs.nixlore.dev>
In-Reply-To: <65680@nixpkgs.nixlore.dev>
References: <65680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/65680#issuecomment-584961941
X-GitHub-Login: brcha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I managed to get VSCode to have DBusMenu support by running it manually with

$ LD_LIBRARY_PATH=/nix/store/32ghafsr1wd8ghrmcmz308nrx781dvfs-libdbusmenu-gtk3-16.04.0/lib code

as seen in the screenshot:

![Screenshot_20200212_015900](https://user-images.githubusercontent.com/37038/74293718-e8101a00-4d3b-11ea-8bec-75851002f16a.png)

I'm a NixOS newb (installed nixos several days ago when I bought a new computer), but I am guessing that adding libdbusmenu-gtk3 as a dependency for vscode (in the generic.nix file, I guess) would fix the problem with global menus for both vscode and vscodium. That would, theoretically, fix the same problem for other apps that have a similar issue (possibly with -gtk2 or _qt packages instead).
