From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [WIP] singular: run autoreconfHook
Date: Fri, 09 Feb 2018 10:39:46 +0000
Message-ID: <34724.c364398722@nixpkgs.nixlore.dev>
In-Reply-To: <34724@nixpkgs.nixlore.dev>
References: <34724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34724#issuecomment-364398722
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Oh interesting thanks for the tip. how do you debug the package in a nix-shell then ? 

Most of the time I don't, since the whole build process is so messy and hard to keep track of.

Instead I just add debug statements to the build and inspect the log and the build dir afterwards.

If you want to though you can either point $out at a folder you can write to (it will work, you just can't do it for the actual installation) or if you're feeling adventurous temporarily remount the store as rw.

> Is it possible to install in /tmp (so that nix-shell can run as plain user) and just cp -r the whole folder to $out during the installPhase ?

Its not that easy, since the build result will have references to the build dir. You'd have to patch all those references afterwards.

> The latest automake stops when it sees configure.in instead of configure.ac. Thus the singular package should rename it to be compatible with newer automake.

So checking out the lastest `nixos-unstable` and `nix-build`ing `sage` doesn't work for you? Because it worked for me the last time I tried. When was that update to automake?


(Side note: Quotes start with `>` on github)
