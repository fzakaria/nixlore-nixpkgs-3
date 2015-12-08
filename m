From: "laMudri" <laMudri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: IBus input methods having no effect in GTK2
Date: Tue, 08 Dec 2015 17:42:48 +0000
Message-ID: <11558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11558
X-GitHub-Login: laMudri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have IBus set up on NixOS 16.03.git.97ccbb9M as follows:

```
programs.ibus = {
  enable = true;
  plugins = [
    pkgs.ibus-anthy
  ];
};
```

It has worked with this configuration a few months ago, but stopped working. The daemon still runs, showing the tray icon and allowing me to select new input methods to use (including Anthy, and I also tested Modern Greek), and those settings affect the tray menu. However, there is no change to the input behaviour. I have tested in Firefox, Terminator, and LibreOffice, so it may not affect Qt.

My `/etc/nixos/configuration.nix` is [here](http://nixpaste.lbr.uno/AThzFDHA). The `programs.ibus.table` stuff is from my changes to include ibus-table (not working yet), but shouldn't affect other plugins. IBus was not working before I started this. I've tried commenting out the `xkbcomp` line, rebuilding, then restarting, but that didn't help.

There are no maintainers for the ibus package, but @gebner and @ericsagnes may be interested.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/11558
