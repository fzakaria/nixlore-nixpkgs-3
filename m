From: "hcmeyer" <hcmeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `services.xserver.displayManager.job.execCmd' is defined multiple times
Date: Sun, 07 Oct 2018 17:37:00 +0000
Message-ID: <47945.c427671526@nixpkgs.nixlore.dev>
In-Reply-To: <47945@nixpkgs.nixlore.dev>
References: <47945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/47945#issuecomment-427671526
X-GitHub-Login: hcmeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No, I had added gnome3 with 17.09, where I started. I hacked about to get
Nix installed from flash and ethernet, and added gnome to get network
manager for wireless. And bluetooth for a trackball I use.

With 18.09. gnome desktop now works, with and without Xorg. I don't know
which desktop I will use.

The purpose of this system was to have something besides fedora, and to
experiment with Haskell.
The computer is an Acer Asipre, with a touch screen and Amd hardware.
I picked it up cheap as refurbished. It is rather idiosyncratic.

Carl

On Sun, Oct 7, 2018 at 12:06 PM Tor Hedin Brønner <notifications@github.com>
wrote:

> Glad it worked. You should be able to replace ...gnome3.enable = true
> with networking.networkmanager.enable = true
> <https://nixos.org/nixos/options.html#networkmanager.enable>, that way
> you'll avoid pulling in a bunch of stuff you don't necessarily want. I'm
> guessing this happened when trying to upgrade to 18.09? Else I can't quite
> understand how gnome3 would pull in gdm.
>
> A display manager is simply used to log into a desktop manager/environment
> like xfce.
>
> —
> You are receiving this because you authored the thread.
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/issues/47945#issuecomment-427664724>,
> or mute the thread
> <https://github.com/notifications/unsubscribe-auth/ACi3ePKi5t_yk3LcXzqod3xs2NV8xLbuks5uiiZ4gaJpZM4XLDMv>
> .
>
