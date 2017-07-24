From: "demokritos" <demokritos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ibus-setup-hangul in ibus-hangul not working
Date: Mon, 24 Jul 2017 18:14:38 +0000
Message-ID: <27619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27619
X-GitHub-Login: demokritos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
In executing ibus-setup-hangul, got this error message:
```
Traceback (most recent call last):
  File "/nix/store/7mny8v5nq9s5a343imn8r31gmwrj36qc-ibus-hangul-1.5.0/share/ibus-hangul/setup/main.py", line 23, in <module>
    from gi.repository import GLib
ImportError: No module named 'gi'

```
### Steps to reproduce
1. configuration.nix
```
  # Select internationalisation properties.
  i18n = {
    consoleFont = "Lat2-Terminus16";
    #consoleKeyMap = "us";
    defaultLocale = "en_US.UTF-8";
    consoleUseXkbConfig = true;
    inputMethod = {
      enabled = "ibus";
      ibus = {
        engines = [ pkgs.ibus-engines.hangul ];
      };
    };
  };
```
2. nixos-rebuild switch
3. run ibus-setup-hangul in a shell

## Technical details

* System: NixOS  17.03.1584.48ecdcf598 (Gorilla)
* Nix version: 1.11.11
* Nixpkgs version: 17.03.1584.48ecdcf598
* Sandboxing enabled: build-use-sandbox = false

---
GitHub: https://github.com/NixOS/nixpkgs/issues/27619
