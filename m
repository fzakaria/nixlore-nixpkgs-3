From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Cleanup GNOME3 default applications
Date: Fri, 23 Aug 2019 00:05:24 +0000
Message-ID: <67310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/67310
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Currently, the gnome3 module automatically adds the following to `environment.systemPackages`

```
optionalPackages = with gnome3; [ baobab eog epiphany evince
  gucharmap nautilus totem vino yelp gnome-bluetooth
  gnome-calculator gnome-contacts gnome-font-viewer gnome-screenshot
  gnome-system-monitor simple-scan
  gnome-terminal gnome-user-docs evolution file-roller gedit
  gnome-clocks gnome-music gnome-tweaks gnome-photos
  nautilus-sendto dconf-editor vinagre gnome-weather gnome-logs
  gnome-maps gnome-characters gnome-calendar accerciser gnome-nettool
  gnome-getting-started-docs gnome-packagekit gnome-software
  gnome-power-manager gnome-todo pkgs.gnome-usage
];
```

I know that `gnome-usage` is still experimental, and probably shouldn't be installed by default.

Does GNOME3 document their distribution defaults anywhere?
I think we could clean this up slightly.

Note that if we remove anything from here it would be a good idea to conditionally add them based off the users `stateVersion`. That way current users won't see these packages magically disappear from their machine.

Or perhaps it's better document that in the release notes.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/67310
