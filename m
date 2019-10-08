From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] appstream-glib: 0.7.15 -> 0.7.16
Date: Tue, 08 Oct 2019 03:57:07 +0000
Message-ID: <70549.r298522596@nixpkgs.nixlore.dev>
In-Reply-To: <70549@nixpkgs.nixlore.dev>
References: <70549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70549#pullrequestreview-298522596
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

regression in gnome3.gnome-dictionary package (builds on master)
```
builder for '/nix/store/ji59fv105v1qa2ihhjmyxbrdms7660c5-gnome-dictionary-3.26.1.drv' failed with exit code 1; last 10 log lines:
  org.gnome.Dictionary.appdata.xml: FAILED:
  • tag-missing           : <content_rating> required [use https://odrs.gnome.org/oars]
  --- stderr ---
  Validation of files failed
  -------

  Full log written to /build/gnome-dictionary-3.26.1/build/meson-logs/testlog.txt
  FAILED: meson-test
  /nix/store/3h2p41h39f14dxbbpsf9lncv639rrzac-meson-0.51.2/bin/meson test --no-rebuild --print-errorlogs
  ninja: build stopped: subcommand failed.
cannot build derivation '/nix/store/65n66nd5v1qaddhzdjhan0whxkj9rhlc-env.drv': 1 dependencies couldn't be built
[88 built (1 failed), 211 copied (456.7 MiB), 143.0 MiB DL]
error: build of '/nix/store/65n66nd5v1qaddhzdjhan0whxkj9rhlc-env.drv' failed
https://github.com/NixOS/nixpkgs/pull/70549
1 package failed to build:
gnome3.gnome-dictionary

39 package were build:
appstream-glib celluloid cozy deja-dup discover empathy feedreader flatpak flatpak-builder gnome-builder gnome-firmware-updater gnome-multi-writer gnome3.cheese gnome3.devhelp gnome3.geary gnome3.gnome-contacts gnome3.gnome-control-center gnome3.gnome-klotski gnome3.gnome-music gnome3.gnome-screenshot gnome3.gnome-software gnome3.gpaste gnome3.lightsoff gnome3.polari gnome3.pomodoro lollypop pantheon.elementary-calendar pantheon.elementary-greeter pantheon.wingpanel-indicator-datetime pantheon.wingpanel-with-indicators parlatype peek piper pithos transmission-remote-gtk transporter xdg-desktop-portal xdg-desktop-portal-gtk zathura
```
