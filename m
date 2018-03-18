From: "LSLeary" <LSLeary@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: urxvtd service doesn't work first time
Date: Sun, 18 Mar 2018 20:57:30 +0000
Message-ID: <23193.c374046463@nixpkgs.nixlore.dev>
In-Reply-To: <23193@nixpkgs.nixlore.dev>
References: <23193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23193#issuecomment-374046463
X-GitHub-Login: LSLeary
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just encountered this issue on a fresh install of ```nixos-minimal-18.03pre130932.cc4677c36ee-x86_64-linux```. I'm also using xmonad, though it might be unrelated.

On boot, ```ps -e | grep urxvt``` shows nothing. Upon opening xterm and running urxvtc, no new window opens but nor does the command return anything; it continues to run the job. Now if I open another xterm and run ```ps -e | grep urxvt``` again I see both a .urxvtd-wrapped and a urxvtc instance, and running urxvtc now spawns a new terminal window as expected.

Earlier when I ran ```nixos-rebuild switch``` I got a torrent of warnings for collisions, I think between with-unicode3 and with-unicode3-with-plugins, even though I've never put the latter in my config. Don't know if it's related. I've since GC'd and cleared old profiles, and the warnings were not reproduced on my most recent ```nixos-rebuild switch```.

Edit: actually I got the collision warnings again, so that's still a thing.
