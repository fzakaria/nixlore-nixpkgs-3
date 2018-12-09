From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pantheon: init at 5.0
Date: Sun, 09 Dec 2018 13:07:40 +0000
Message-ID: <48637.c445536896@nixpkgs.nixlore.dev>
In-Reply-To: <48637@nixpkgs.nixlore.dev>
References: <48637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48637#issuecomment-445536896
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Using the upsteam method would be easier to maintain, so i have created an issue. For now it works!

Thanks :sparkles: 

> Regarding issue 3.: I'm able to connect to a unprotected Wifi (Freifunk), but not to one with password. Wired connection works

I don't think that's related to that one, as I have the "workaround".
Though now that you mention it, playing around with the indicator and in switchboard, there's some issues. I'll be debugging that today.

In particular, selecting "Store the password only for this user" won't store any credentials.

> Regarding 5.: The keyring is the place the credentials are saved, so creating a default keyring when no keyring exists is ok and setting a password for it will secure the credentials. (Maybe UX would be better when user login is used, but that is something only upstream can implement)

I actually don't remember how this works in gnome or elementary. Last time I checked it would be unlocked on login because it was the users password.

> Regarding 8.: I get this error when clicking on +:
> CUPS probably has to be enabled. Maybe do that by default?

Currently gnome and elementary are conditioning this upon `services.printing.enable`.
I'm not sure why it isn't default in gnome either. @jtojnar Any comments?

> Regarding 9.: Could lib.mkDefault or some Nix magic to combine both settings be used to fix this?

I'll probably have to refactor both modules to be compatible.

Though on the topic of defaults, not setting this config:
```nix
services.xserver.desktopManager.default = "pantheon";
services.xserver.displayManager.lightdm.enable = true;
services.xserver.displayManager.lightdm.greeters.elementary.enable = true;
```
Will result in a pretty bad experience for these reasons

- elementary doesn't work nicely without lightdm
I you were to use GDM you'll get no screensaver or lock screen
- not setting `default = "pantheon"` will never start a pantheon session
Known issue in NixOS https://github.com/NixOS/nixpkgs/pull/43992#commitcomment-30087235

So I'm thinking I should move that into the module.
