From: "alex-ameen" <alex-ameen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Should be able to use libinput as alternative to evdev
Date: Thu, 09 Aug 2018 03:27:27 +0000
Message-ID: <17841.c411624900@nixpkgs.nixlore.dev>
In-Reply-To: <17841@nixpkgs.nixlore.dev>
References: <17841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17841#issuecomment-411624900
X-GitHub-Login: alex-ameen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey I have been struggling with this same issue for the last couple of days. I wanted to leave some breadcrumbs for people who might run into this down the line.

I have been trying to enable my touchpad on a dell laptop. I tried the usual options with no luck. (enabling libinput or synaptics in my config). Neither of these seemed to work. But I just made kind of breakthrough that might be helpful to people later.
The short rundown is:
With "libinput" enabled (services.xserver.libinput.enable = true;) rebuilding would create the expected "/etc/X11/40-libinput.conf"
For these changes to take effect I needed to restart X. This can be accomplished by rebooting or forcing it to restart with "systemctl restart display-manager". I had repeatedly been trying to just let it reboot, which was not working.
I discovered that when I would restart X without a reboot cycle, the trackpad would work!
The reason : after a reboot cycle "/etc/X11/40-libinput.conf" is MISSING unless I rebuild the system after booting. Following a rebuild I need to restart X with systemctl.

It seems that during the creation of the /etc directory that occurs during boot, libinput is not built (I have not yet discovered why). I am going to look into why.

In any case I hope this breadcrumb is helpful to someone down the line!
**TLDR;**
After a boot cycle "/etc/X11/40-libinput.conf" is missing and needs to be manually linked.
After every boot link it with "ln" or :
Alternatively you can just do "nixos-rebuild switch" to rebuild the /etc directory
Restart X manually using "systemctl restart display-manager"

**EDIT:**
I resolved my issue. The source of the problem was a total tangeant. Huge thanks to "Clever" on the IRC for helping me find it.
I had not properly configured my boot loader which was causing this whole weird issue with loading old versions of /etc.
Things were corrected by PROPERLY LABELING my boot parition. Even though I explicitly named it in my config, because my boot partition was not labeled, it was not being updated.
