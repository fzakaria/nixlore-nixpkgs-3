From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Cannot add printer with GNOME GUI (grayed out)
Date: Fri, 01 Jan 2016 09:21:27 +0000
Message-ID: <12058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12058
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Open `gnome-control-center` and select "Printers". The "Add new printer" button is grayed out, making it impossible to add a printer.

This is what the program prints to the terminal:

```
(gnome-control-center:16664): printers-cc-panel-WARNING **: Your system does not have the cups-pk-helper's policy "org.opensuse.cupspkhelper.mechanism.all-edit" installed. Please check your installation
```

Relevant configuration.nix snippet:

```
  services = {
    ...
    printing.enable = true;
    xserver.desktopManager.gnome3.enable = true;
  };
```

(I don't know if this is relevant, but I found `gnome.libgnomecups` package in nixpkgs, but it is for GNOME 2.)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/12058
