From: "Sophia-Gold" <Sophia-Gold@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: X Windows freezes on launch since upgrading to 17.03
Date: Sun, 17 Sep 2017 19:05:50 +0000
Message-ID: <29290.c330073792@nixpkgs.nixlore.dev>
In-Reply-To: <29290@nixpkgs.nixlore.dev>
References: <29290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29290#issuecomment-330073792
X-GitHub-Login: Sophia-Gold
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yup, commenting out everything but xterm is displaying the same behavior as previously. I should note it does load a prompt, but it doesn't tile to cover the full screen and the cursor and keyboard remain frozen. 

My assumption that my regular setup (gdm + gnome3 + xmonad) doesn't get past the display manager is just based on it freezing on a blank screen of the gdm color rather than loading my desktop background. 

I'm by no means an expert on debugging with journalctl, but it seems to support this: as you can see in the numerous dumps I posted above, in all the cases when I have X Windows enabled it seems to load fine, connect to WiFi, and then doesn't show any obvious errors while it remains frozen. From what I can tell it never even tries to load a desktop and/or window manager.

And yes, my general practice with changes like this is to run `nixos-rebuild boot` and then boot from GRUB default (whereas when just adding packages I'll use `nixos-rebuild switch`). Please do feel free to be patronizing...unless anyone can reproduce this based on my configuration.nix then we're starting to rule out anything other than human error :confused:
