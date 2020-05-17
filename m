From: "Soundtoxin" <Soundtoxin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: KDE Connect non-functional on Sway
Date: Sun, 17 May 2020 08:23:21 +0000
Message-ID: <87785.c629761242@nixpkgs.nixlore.dev>
In-Reply-To: <87785@nixpkgs.nixlore.dev>
References: <87785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/87785#issuecomment-629761242
X-GitHub-Login: Soundtoxin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>Could you give some info regarding your network configuration?

(unsure if you meant physical network layout or software, but...)
Plain old ethernet on the computer, although occasionally it auto connects to my WiFi despite being plugged into ethernet, but this doesn't seem to cause issues elsewhere and it's the same LAN. Android phone is on the house WiFi. I can ssh/sftp to the computer from the phone by hostname, so they can clearly connect to each other in general.
I don't have any mention of avahi in my configuration.nix, but I'm using NetworkManager, which does all sorts of things.

```
brad@anpan:~/ > kdeconnect-indicator
QSocketNotifier: Can only be used with threads started with QThread
Using Wayland-EGL
```
I ran this first, went to check if kdeconnectd had been running via htop, and it had been, but killing it and running the command again gave identical output.
Thanks for the help so far, I hope we can figure this out.
By the way, I'm not sure if it was clear in my original post, but when I heard that it may be a dbus issue, I'd heard that Sway specifically had given some people dbus issues. So, there's a chance that your experience wouldn't be the same on Sway as it is on Awesome WM.
