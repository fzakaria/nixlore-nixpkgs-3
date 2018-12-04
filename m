From: "M-Gregoire" <M-Gregoire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nextcloud-client: switch to libsecret and use it by default
Date: Tue, 04 Dec 2018 14:26:13 +0000
Message-ID: <51044.c444117717@nixpkgs.nixlore.dev>
In-Reply-To: <51044@nixpkgs.nixlore.dev>
References: <51044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51044#issuecomment-444117717
X-GitHub-Login: M-Gregoire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ma27 Thank you for your extensive answer! I will try to investigate further.

Note that I'm not using Gnome but i3, I only use gnome3 services to enable the keyring
```
  # Seahorse depends on dconf
  programs.dconf.enable = true;
  # gconf needed by thunderbird
  # See https://github.com/NixOS/nixpkgs/issues/13287
  services.dbus.packages = [ pkgs.gnome3.dconf pkgs.gnome2.GConf ];
  services.gnome3 = {
      gnome-keyring.enable = true;
      seahorse.enable = true;
  };
  security.pam.services.lightdm.enableGnomeKeyring = true;
```

I'm unsure this is the best way to do it however. I've also noticed though `seahorse` that my keyring doesn't seems to unlock at startup so that might not by a nextcloud problem, even though It used to work fine.

I'll keep you updated.
