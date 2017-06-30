From: "jameysharp" <jameysharp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: GNOME Shell browser integration needs native host connector
Date: Fri, 30 Jun 2017 05:18:41 +0000
Message-ID: <26981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26981
X-GitHub-Login: jameysharp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I want to use <https://extensions.gnome.org/> to install gnome-shell extensions in my GNOME 3 desktop environment, but the site currently reports that "Although GNOME Shell integration extension is running, native host connector is not detected."

### Steps to reproduce

I set these options in `/etc/nixos/configuration.nix`:
```
  services.xserver.displayManager.gdm.enable = true;
  services.xserver.desktopManager.gnome3.enable = true;
```
and installed firefox-54.0 using `nix-env`.

Visiting <https://extensions.gnome.org/> then told me to install the [Firefox "GNOME Shell integration" add-on](https://addons.mozilla.org/en-US/firefox/addon/gnome-shell-integration/), which I did using the in-browser "Add to Firefox" button.

Visiting the GNOME Shell extensions site again, it now says, "Although GNOME Shell integration extension is running, native host connector is not detected."

## Technical details

* System: NixOS 17.03.1447.9e5a13f6f1 (Gorilla)
* Nix version: 1.11.11
* Nixpkgs version: 17.03.1447.9e5a13f6f1
* Sandboxing enabled: false

I spent a little while trying to figure out how to write a nix expression to build the native host connector, modeling it after the documented [instructions for building chrome-gnome-shell from source](https://wiki.gnome.org/Projects/GnomeShellIntegrationForChrome/Installation#Cmake_installation), but I don't understand D-Bus services and such well enough. Also, this is my first nix packaging experiment...

Still, in case it might help, here's as far as I got:
```
with import <nixpkgs> {};

let
  name = "chrome-gnome-shell";
  version = "9";
  src = fetchurl {
    url = "https://git.gnome.org/browse/chrome-gnome-shell/snapshot/${name}-${version}.tar.xz";
    sha256 = "0j6lzlp3jvkpnkk8s99y3m14xiq94rjwjzy2pbfqgv084ahzmz8i";
  };

  python = pkgs.pythonPackages;
in
python.buildPythonApplication {
  inherit name version src;
  sourceRoot = "${name}-${version}/connector";

  propagatedBuildInputs = [ python.pygobject3 python.requests2 ];

  postInstall = ''
    sed 's!\''${CMAKE_INSTALL_FULL_BINDIR}!'"$out/bin!" org.gnome.ChromeGnomeShell.service.in > $out/bin/org.gnome.ChromeGnomeShell.service
  '';
}
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/26981
