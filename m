From: "DamienCassou" <DamienCassou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] evince: add shared_mime_info dir to XDG_DATA_DIRS env variable
Date: Sat, 26 Mar 2016 16:44:26 +0000
Message-ID: <14217.c201890485@nixpkgs.nixlore.dev>
In-Reply-To: <14217@nixpkgs.nixlore.dev>
References: <14217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14217#issuecomment-201890485
X-GitHub-Login: DamienCassou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you, your new patch helps.  I even have the impression that I can remove these GTK variables from the emacs' systemd unit definition. Do you agree that they are not necessary anymore?

```
{ [..]
    environment = {
      # Some variables for GTK applications I will launch from Emacs
      # (typically evince and the gnome-terminal)
      GTK_DATA_PREFIX        = config.system.path;
      GTK_PATH               = "${config.system.path}/lib/gtk-3.0:${config.system.path}/lib/gtk-2.0";
      GDK_CORE_DEVICE_EVENTS = "1"; # https://github.com/stumpwm/stumpwm/wiki/FAQ#my-mouse-wheel-doesnt-work-with-gtk3-applications
}
}
```
