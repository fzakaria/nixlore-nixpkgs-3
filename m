From: "pmarreck" <pmarreck@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Snap support
Date: Tue, 06 Dec 2022 21:51:05 +0000
Message-ID: <30336.c1340056724@nixpkgs.nixlore.dev>
In-Reply-To: <30336@nixpkgs.nixlore.dev>
References: <30336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30336#issuecomment-1340056724
X-GitHub-Login: pmarreck
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@RyzeNGrind What do you need to/intend to install via snap/flatpak/appimage?

Note that all those solutions I just mentioned are comparatively weak attempts to solve the problem that Nix/NixOS solves definitively. So there is, fundamentally, a philosophical hurdle to surmount, as any Nix[OS] developer/believer will tell you that any energy spent on bringing better snap/flatpak/appimage compatibility is literally better spent figuring out how to get the relevant apps up natively on `nixpkgs`.

It would be like going to the Cadbury chocolate factory and asking when they will have better carob chip support. :laughing: "Hey Elon, when will you come out with a car that has a gas generator? We still have a few use cases where gas is more plentiful than high voltage." 

That all said, like I said recently, I'm currently using Steam via Flatpak. This is absolutely a less than ideal situation, but I was struggling with some games, and I unfortunately don't have the time to help track down the missing configurations that would make those work (context: I have a 17 month old kid. Kiss your freetime goodbye, in case you aren't a parent yet! I hear it gets easier "in a few years"... sigh) Since I now love NixOS AND games, I would absolutely be willing to help the devs responsible for the Steam derivation figure out any remaining hurdles as soon as I have the time (hmmm, is it possible to lend games to steam friends? I have... A LOT of games)... but I don't.

Note that the other advantage of figuring out how to get a given app up on Nix[OS] is that once it's up, it's quite possible that it will be up *for good*, since updates breaking unrelated things ::cough:: glibc, ssl ::cough:: is virtually non-existent (notable exceptions include: things like graphics drivers, which everything in the GUI has to share, or window managers, of which you can only run 1 at a time). Maybe that's why `nixpkgs` has (I think) the largest number of available Linux packages across all Linux distros- The stuff that breaks from updates in those other distros takes labor to fix, and that's (almost) completely eliminated labor here.
