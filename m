From: "michalrus" <michalrus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: LightDM: no way to define icon fallback
Date: Sun, 22 Oct 2017 18:38:47 +0000
Message-ID: <30694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30694
X-GitHub-Login: michalrus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

When setting a custom theme for lightdm-gtk-greeter:

```nix
{
  services.xserver.displayManager.lightdm = {
    enable = true;
    greeters.gtk = {
      theme.package = pkgs.breeze-gtk;
      theme.name = "Breeze";
      iconTheme.package = pkgs.breeze-icons;
      iconTheme.name = "breeze";
    };
  };
}
```

… some (all?) of the icons are missing.

Regular `.gtkrc` allows one to define `gtk-fallback-icon-theme="hicolor"`.

Maybe it would be better to start LightDM with `GTK_PATH=…` and similar variables pointing to `/run/current-system/…`, as they do for regular users (reuse that code), and then get rid of the `.package` options, leaving only `.name`. But that’ impure. I dunno. ¯\\_(ツ)\_/¯

### Steps to reproduce

Use the code above and restart `display-manager.service`.

## Technical details

* System: 17.03.1844.83706dd49f (Gorilla)
* Sandboxing enabled: yes

---
GitHub: https://github.com/NixOS/nixpkgs/issues/30694
