From: "JeffreyBenjaminBrown" <JeffreyBenjaminBrown@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Many systemd units are not-found after fresh install
Date: Tue, 15 Nov 2022 19:33:24 +0000
Message-ID: <88597.c1315775178@nixpkgs.nixlore.dev>
In-Reply-To: <88597@nixpkgs.nixlore.dev>
References: <88597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/88597#issuecomment-1315775178
X-GitHub-Login: JeffreyBenjaminBrown
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(I first posted [this same issue on the NixOS Discourse](https://discourse.nixos.org/t/fresh-minimal-kde-install-gives-error-unit-window-manager-service-not-found/23093).)

I'm having a similar problem -- specifically, the error, "Unit window-manager.service not found", which is preventing me from using the graphical desktop environment (in my case, KDE).

I installed NixOS 22.05 on a new machine using the latest (as of Friday, 2022-11-04) Plasma .iso. Plasma didn't load in the installer, so I installed from the command line. When I boot, Plasma still doesn't load.

Apeing some instructions in the NixOS manual, I log into this bare-shell system and attempt to start KDE manually. I have the following interaction:

```
[jeff@gobbledygook]$ systemctl start display-manager
==== AUTHENTICATING FOR org.freedesktop.systemd1.manage-units ====
Authenticating as: jeff # I typed this in
Password:               # I typed this in, too, though you can't see it
==== AUTHENTICATION COMPLETE ====

[jeff@gobbledygook]$ systemctl start window-manager
==== AUTHENTICATING FOR org.freedesktop.systemd1.manage-units ====
Authenticating as: jeff # I typed this in
Password:               # I typed this in, too, though you can't see it
==== AUTHENTICATION COMPLETE ====
Failed to start window-manager.service: Unit window-manager.service not found.
```

My [configuration on this system](https://github.com/JeffreyBenjaminBrown/nixos-experiments/blob/75ca85bef8c784154a4ac5464479310d57bb2213/config/configuration.nix) is extremely basic. (I always start new systems that way.) I haven't run any channel-related commands except `sudo nix-channel --list`, which reports that I'm on `nixos-22.05`.
