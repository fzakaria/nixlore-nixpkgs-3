From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/pam: add service generation for swaylock
Date: Wed, 27 May 2020 18:08:55 +0000
Message-ID: <89019.c634845631@nixpkgs.nixlore.dev>
In-Reply-To: <89019@nixpkgs.nixlore.dev>
References: <89019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89019#issuecomment-634845631
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, that's the case then. IMO the `home-manager` module should recommend to also enable Sway system-wide (`programs.sway.enable`) so that all relevant options are set:
```
    security.pam.services.swaylock = {};
    hardware.opengl.enable = mkDefault true;
    fonts.enableDefaultFonts = mkDefault true;
    programs.dconf.enable = mkDefault true;
    # To make a Sway session available if a display manager like SDDM is enabled:
    services.xserver.displayManager.sessionPackages = [ swayPackage ];
```
(A default system configuration most likely lacks the first and last option.)

And this shouldn't cause any conflicts (though I'm not familiar with the home-manager module).
