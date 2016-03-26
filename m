From: "DamienCassou" <DamienCassou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Use wrapGAppsHook to wrap environment variables in some gnome3 applications
Date: Sat, 26 Mar 2016 09:00:00 +0000
Message-ID: <14121.c201737829@nixpkgs.nixlore.dev>
In-Reply-To: <14121@nixpkgs.nixlore.dev>
References: <14121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14121#issuecomment-201737829
X-GitHub-Login: DamienCassou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have a problem with this patch: I can't open evince from emacs client anymore. My setup: emacs is started by a user systemd unit. I only use the emacs client. To make this work, my systemd unit contains:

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

This has been working fine for at least a year. This patch broke this setup. I tried to remove this manual definition of GTK environment variables without success. As soon as I revert the patch, things work again. The symptom: when opening a pdf with evince from emacs client, I get:

```
File type application/octet-stream type (application/octet-stream) is not supported
```

And no pdf is displayed.
