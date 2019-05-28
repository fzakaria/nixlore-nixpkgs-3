From: "GRBurst" <GRBurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Issues starting gnome-keyring outside MATE or GNOME
Date: Tue, 28 May 2019 13:06:20 +0000
Message-ID: <61539.c496508204@nixpkgs.nixlore.dev>
In-Reply-To: <61539@nixpkgs.nixlore.dev>
References: <61539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/61539#issuecomment-496508204
X-GitHub-Login: GRBurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@worldofpeace sry for the late response.
My related configuration:
  - No DE
  - `i3` as WM
  - `lightdm` as DM with autologin

I enabled `gnome-keyring` by setting `services.gnome3.gnome-keyring.enable = true`.

I expect the `gnome-keyring` to be unlocked after boot or after login (logging in after logging out), but I neither see any running service nor does any program relying on it. If I manually start the `gnome-keyring-daemon` by hand, e.g. with `gnome-keyring-daemon --start -d --components=pkcs11,secrets,ssh`, everything works as expected. Hence, it seems that the service is not started.

Configuring the implementation of the option does not solve the issue.
```nix
    environment.systemPackages = [ pkgs.gnome3.gnome-keyring ];
    services.dbus.packages = [ pkgs.gnome3.gnome-keyring pkgs.gcr ];
    security.pam.services.login.enableGnomeKeyring = true;
```

However, this options worked earlier.

Furthermore, I'd like to unlock it automatically but this does not work either (using e.g. `pam.services.lightdm.enableGnomeKeyring = true`).
