From: "Julian" <Julian@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Missing WiFi driver while installing NixOS 16.03 on my Mac Mini 7,1
Date: Wed, 01 Dec 2021 17:01:50 +0000
Message-ID: <15162.c983841494@nixpkgs.nixlore.dev>
In-Reply-To: <15162@nixpkgs.nixlore.dev>
References: <15162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15162#issuecomment-983841494
X-GitHub-Login: Julian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In case anyone else has the same issue, after https://github.com/NixOS/nixpkgs/issues/15162#issuecomment-751451253 I still have some remaining issues trying to install on a Mac (an iMac in my case).

WiFi in the live USB works fine, but in the installed system I still can't get it to work. First one is a silly one, which is if you find you have no WiFi adapter found by Gnome after the install, you have to make sure you remembered to add your user to the `networkmanager` group via `extraGroups`, c.f. https://nixos.org/manual/nixos/stable/#sec-user-management.

~~Second is even after that, now I can connect to WiFi, but cannot get to the internet, just my local network. Somehow I think default routes I believe are being incorrectly discovered, but I don't know how to fix that yet. Will update after figuring it out (or asking for help).~~

EDIT: OK, indeed it was incorrect default routes, running `sudo ip route del default && sudo ip route add default via $MYROUTERIP` lets me reach the internet now. Not sure why the LiveUSB got me working internet and the booted system didn't -- I'm no expert neither on NixOS nor networking, so this may be offtopic for this ticket, if so feel free to hide the comment, but leaving it here given as I say, this worked fine on the LiveUSB boot, and I have no other LAN devices with WiFi issues, so maybe it'll help someone else.
