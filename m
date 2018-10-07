From: "hcmeyer" <hcmeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `services.xserver.displayManager.job.execCmd' is defined multiple times
Date: Sun, 07 Oct 2018 15:29:58 +0000
Message-ID: <47945.c427661985@nixpkgs.nixlore.dev>
In-Reply-To: <47945@nixpkgs.nixlore.dev>
References: <47945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/47945#issuecomment-427661985
X-GitHub-Login: hcmeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you, Tor.

/etc/nixos/configuration.nix said:

# Enable the xfce Desktop Environment.
  services.xserver.displayManager.sddm.enable = true;
  services.xserver.desktopManager.xfce.enable = true;
  services.xserver.desktopManager.gnome3.enable = true;
  #
I changed it to:
# Enable the xfce Desktop Environment.
  #services.xserver.displayManager.sddm.enable = true;
  services.xserver.desktopManager.xfce.enable = true;
  services.xserver.desktopManager.gnome3.enable = true;
  #
to turn off sddm, and the system built and worked.

I use the xfce desktop, the gnome3 desktop does not work on this particular
laptop.
I have to enable gnome3 for network manager and bluetooth.
I have never tried kde on this system, I don't like it much, and it did not
appear as an option on the login screen.

I am curious why sddm is a display manager, and gnome3 and xfce are desktop
managers, in this section.

Carl

On Sat, Oct 6, 2018 at 8:10 PM Tor Hedin Brønner <notifications@github.com>
wrote:

> Ah, sorry should've specified that I was referring to your system
> configuration file: /etc/nixos/configuration.nix.
>
> If both gdm and sddm is enabled in your config, simply remove the one you
> don't want (gdm is typically used by gnome and sddm by plasma/kde). If
> that's not the case we're dealing with a bug (probably triggered by
> enabling the plasma5 and gnome3 desktop managers).
>
> Stuff to try out if the above doesn't work or apply would be to explicitly
> set the display manager to your preference (eg. gdm if you're using gnome
> and sddm if you're using plasma). If that doesn't work try to also
> disable the display manager you're not using, eg. services.xserver.displayManager.sddm.enable
> = false. That should hopefully fix it until we can fix the problem
> properly.
>
> —
> You are receiving this because you authored the thread.
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/issues/47945#issuecomment-427615251>,
> or mute the thread
> <https://github.com/notifications/unsubscribe-auth/ACi3ePhzD3K2lv_Wtig3MUSBcl3-HO8nks5uiUZfgaJpZM4XLDMv>
> .
>
