From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GDM (Wayland) falls back to X if GNOME3 is not enabled
Date: Sun, 22 Dec 2019 21:06:36 +0000
Message-ID: <76169.c568302861@nixpkgs.nixlore.dev>
In-Reply-To: <76169@nixpkgs.nixlore.dev>
References: <76169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/76169#issuecomment-568302861
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So gdm doesn't do its own graphics, instead it starts a special gnome-shell session.

In particular we need at the very least expose the user services provided by `gnome-session` and `gnome-shell`:

> gnome-session-binary[792]: WARNING: Falling back to non-systemdstartup procedure due to error: GDBus.Error:org.freedesktop.systemd1.NoSuchUnit: Unit gnome-session-wayland@gnome.target not found.

I did some poking around, adding this seems to be the minimal things gdm needs (though it might be good to add `gnome-settings-daemon` too):
```
    systemd.packages = with pkgs.gnome3; [ gnome-session gnome-shell];
    environment.systemPackages = with pkgs.gnome3; [ adwaita-icon-theme ];

```

Unfortunately just adding that to the gdm module doesn't work when enabling the gnome shell desktop since  `gnome-shell` is added to `systemd.packages` elsewhere (through being a xdg-portal) resulting in a broken system build. Ideally `systemd.packages` would be a set (couldn't find a `setOf` though, not sure if this already exists?).
