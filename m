From: "fusion809" <fusion809@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] runescape-launcher: init at 2.2.4, fixes #30582
Date: Wed, 01 Nov 2017 17:35:30 +0000
Message-ID: <31075.c341180340@nixpkgs.nixlore.dev>
In-Reply-To: <31075@nixpkgs.nixlore.dev>
References: <31075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31075#issuecomment-341180340
X-GitHub-Login: fusion809
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well at least it's starting now, but not very successfully. This is what pops up (and it stays stuck at this, no game window (where you play RS) pops up):

![screenshot_20171102_033043](https://user-images.githubusercontent.com/4717341/32288111-9e789978-bf7e-11e7-8302-40abb92cc058.png)

and this is what I get from the command-line:

```bash
/nix/store/2a8nk14b9zqs8r8k5sg6yvrvsph9phjb-runescape-launcher-2.2.4/share/games/runescape-launcher
/runescape: /usr/lib/libcurl.so.4: no version information available (required by /nix/store/2a8nk14
b9zqs8r8k5sg6yvrvsph9phjb-runescape-launcher-2.2.4/share/games/runescape-launcher/runescape)

(runescape:1958): Gtk-WARNING **: Unable to locate theme engine in module_path: "murrine",

(runescape:1958): Gtk-WARNING **: Unable to locate theme engine in module_path: "murrine",

(runescape:1958): Gtk-WARNING **: Unable to locate theme engine in module_path: "murrine",

(runescape:1958): Gtk-WARNING **: Unable to locate theme engine in module_path: "adwaita",

(runescape:1958): Gtk-WARNING **: Unable to locate theme engine in module_path: "adwaita",

(runescape:1958): Gtk-WARNING **: Unable to locate theme engine in module_path: "murrine",

(runescape:1958): Gtk-WARNING **: Unable to locate theme engine in module_path: "murrine",

(runescape:1958): Gtk-WARNING **: Unable to locate theme engine in module_path: "murrine",

(runescape:1958): Gtk-WARNING **: Unable to locate theme engine in module_path: "murrine",

(runescape:1958): Gtk-WARNING **: Unable to locate theme engine in module_path: "murrine",

(runescape:1958): Gtk-WARNING **: Unable to locate theme engine in module_path: "murrine",

(runescape:1958): Gtk-WARNING **: Unable to locate theme engine in module_path: "murrine",

(runescape:1958): Gtk-WARNING **: Unable to locate theme engine in module_path: "murrine",

(runescape:1958): Gtk-WARNING **: Unable to locate theme engine in module_path: "murrine",

(runescape:1958): Gtk-WARNING **: Unable to locate theme engine in module_path: "murrine",

(runescape:1958): Gtk-WARNING **: Unable to locate theme engine in module_path: "murrine",
/home/fusion809/Jagex/launcher/rs2client: /usr/lib/libcurl.so.4: no version information available (required by /home/fusion809/Jagex/launcher/rs2client)
libGL error: unable to load driver: i965_dri.so
libGL error: driver pointer missing
libGL error: failed to load driver: i965
libGL error: unable to load driver: i965_dri.so
libGL error: driver pointer missing
libGL error: failed to load driver: i965
libGL error: unable to load driver: swrast_dri.so
libGL error: failed to load driver: swrast
```

runescape-launcher installed via pacman from the Arch User Repository runs like a charm though and all I get from the command-line with it is:

```bash
/usr/share/games/runescape-launcher/runescape: /usr/lib/libcurl.so.3: no version information available (required by /usr/share/games/runescape-launcher/runescape)
/home/fusion809/Jagex/launcher/rs2client: /usr/lib/libcurl.so.3: no version information available (required by /home/fusion809/Jagex/launcher/rs2client)
```

and if you're wondering, yes I did reboot after installing the new kernel.
