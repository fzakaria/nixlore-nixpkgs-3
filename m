From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `services.xserver.displayManager.job.execCmd' is defined multiple times
Date: Sun, 07 Oct 2018 00:09:59 +0000
Message-ID: <47945.c427615251@nixpkgs.nixlore.dev>
In-Reply-To: <47945@nixpkgs.nixlore.dev>
References: <47945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/47945#issuecomment-427615251
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, sorry should've specified that I was referring to your system configuration file: `/etc/nixos/configuration.nix`.

If both `gdm` and `sddm` is enabled in your config, simply remove the one you don't want (`gdm` is typically used by `gnome` and `sddm` by plasma/kde). If that's not the case we're dealing with a bug (probably triggered by enabling the `plasma5` and `gnome3` desktop managers). 

Stuff to try out if the above doesn't work or apply would be to explicitly set the display manager to your preference (eg. `gdm` if you're using gnome and `sddm` if you're using plasma). If that doesn't work try to also disable the display manager you're not using, eg. `services.xserver.displayManager.sddm.enable = false`. That should hopefully fix it until we can fix the problem properly.
