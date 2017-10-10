From: "esthermations" <esthermations@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Enabling IBus doesn't put ibus-setup in $PATH
Date: Tue, 10 Oct 2017 03:03:09 +0000
Message-ID: <30265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30265
X-GitHub-Login: esthermations
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

On a system built from the `nixpkgs-unstable` channel, setting the following in `configuration.nix`:

```
i18n.inputMethod = {
    enabled = "ibus";
    ibus.engines = with ibus.engines; [ anthy ];
};
```

Does not put the `ibus-setup` program in my $PATH. This program is generally how you configure IBus, so it being missing is a problem. It causes the "Preferences" button in the IBus systray right-click menu to do nothing.

### Steps to reproduce

- Enable IBus as in the example above
- Log out and back in, or maybe reboot completely to be sure
- Run `ibus-daemon -drx` manually (it doesn't auto-start for some reason)
- Right-click the tray icon and click "Preferences", confirming it does nothing
- Try running `ibus-setup` from a terminal to confirm `ibus-setup` isn't in your $PATH

## Technical details

* System: 18.03pre117347.66f8512e4f (Impala)
* Nix version: nix-env (Nix) 1.11.15
* Nixpkgs version: "18.03pre117347.66f8512e4f"
* Sandboxing enabled: false

---
GitHub: https://github.com/NixOS/nixpkgs/issues/30265
