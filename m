From: "guyzmo" <guyzmo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixpkgs search hanging the system
Date: Sun, 22 Feb 2015 13:28:57 +0000
Message-ID: <6515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6515
X-GitHub-Login: guyzmo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I saw #3594, but I believe it should be made as another issue, as first I can't tell whether this is a regression as I'm not a long term user of nix, and secondly the issue is not a few seconds of wait, but a system freeze for a few minutes.

I'm not using a standalone nixos, I'm running nixpkgs on top of a Debian Wheezy, running X.Org X Server 1.12.4 and gnome-shell 3.4.2. My system is not really recent, but decent enough to not feel the need to upgrade for many years (quad-core 2.4GHz, 4GB in dual-channel, WD Black Caviar 10kRPM disks). But whenever I do `nix-env -qa` or have `nox` updating the cache, I'm sure I can go get a coffee, take a shower or do something else, because I know my computer is hanging for about 10 minutes, that ends with gnome-shell getting killed, and all operations back to normal. During that hanging, there's no way to interact with the computer and it's impossible to ssh in. 

I did not do all the tests I might think of (like keeping a ssh session opened and see what happens), I've heard from some that going back and forth to the console restores it (though I'd have to restart Xorg, as for an unknown reason I need to restore the console switching keybinds)... Because I need to crack on working on my current project, and waiting for the system to pass the hanging for 10 minutes for each test is not negligible :-)

So I wonder whether this is a known issue with a known solution that I could have found if my duckduck-fu was better? Or is it something related to my system configuration, like some dbus mess (because when you don't know, it's always dbus' fault!) happening making both nix-env and gnome-shell angry at each other for ten minutes? Or is my hardware too crappy to run nix-env?

Even a `find` or a `grep -r` within the nixpkgs takes less time and does not hang my system! So I tend to believe there's more to that than just an I/O issue.

That said, nix is really being the missing tool on my debian to have both a stable/simple system for everyday use, with the ability to have up to date version of packages finely managed for development purposes! For that, thanks a lot! ;-)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/6515
