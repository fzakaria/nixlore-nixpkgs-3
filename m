From: "jcrben" <jcrben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Completely freezes when shutting down / rebooting / logging out
Date: Sat, 12 May 2018 01:31:49 +0000
Message-ID: <40388.c388520962@nixpkgs.nixlore.dev>
In-Reply-To: <40388@nixpkgs.nixlore.dev>
References: <40388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40388#issuecomment-388520962
X-GitHub-Login: jcrben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~`nixos-unstable` channel currently does not work for me - when I try running `sudo nixos-rebuild --upgrade switch` from stable 18.03, I get immediately (no reboot?) dropped into tty1 with a short message ("Welcome to NixOS 18.03...) and my keyboard does not work. I then have to press the power button to turn off and select the prior generation.~~

Well, being dropped in a tty where my keyboard does not work is a jarring experience (maybe related to https://github.com/NixOS/nixpkgs/issues/40218?) but it turns out that if I select the unstable generation after rebooting with the power button my system does boot OK. I'm running KDE Plasma + i3. ~~Chromium doesn't really seem to work, but that's off-topic here...~~ (worked after upgrading)

@Pauan any chance you could share your entire `configuration.nix` and `hardware-configuration.nix` plus laptop model? I could try running your exact config on my thinkpad t460s. Not sure what the scope of "fresh configuration" and "old configuration" entails.
