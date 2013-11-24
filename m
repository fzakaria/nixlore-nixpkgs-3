From: "bluescreen303" <bluescreen303@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: live cd chrashes when trying to install NixOS (live dvd version nixos-graphical-13.10.35450.912f584-x86_64-linux)
Date: Sun, 24 Nov 2013 13:40:17 +0000
Message-ID: <1224.c29155517@nixpkgs.nixlore.dev>
In-Reply-To: <1224@nixpkgs.nixlore.dev>
References: <1224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1224#issuecomment-29155517
X-GitHub-Login: bluescreen303
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

it's very very unlikely that fuse can cause troubles that hang your system, as the livecd does not try to mount anything via a fuse filesystem but only loads support modules for it.

Are you certain fuse is causing the problem? Or did you just assume it must have been fuse, as it is the last message on screen? Systemd (the init system that nixos uses) is highly concurrent so there might be 10 tasks starting up simultaneously.

Also: does the system really hang, or does it look like only the screen freezes? I've had "crashes" in the past where my screen froze, but my keyboard (caps/num) lights kept working and I was even able to remotely shut down the machine via ssh. 

@edolstra : is there a boot parameter to tell systemd to do everything sequencially? Preferrably with a small pause between the steps.
