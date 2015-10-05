From: "msteen" <msteen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Optional services in Gnome 3
Date: Mon, 05 Oct 2015 16:34:37 +0000
Message-ID: <10241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10241
X-GitHub-Login: msteen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Most of the services enabled by default when enabling Gnome 3 as the desktop manager are only required by the optional packages. Requiring you to disable them when you only want to use the core packages and a small subset of the optional packages.

I disabled the optional packages by excluding them:
    environment.gnome3.excludePackages = pkgs.gnome3.optionalPackages;

And added the ones I wanted to keep in environment.systemPackages. 

The following services are all optional, they only disable parts of Gnome, but are nog required for it to run correctly.

```
# Used in e.g. GParted to acquire the necessary rights
# without having to open it as administrator.
security.polkit

# GNOME Disks (gnome-disk-utility) is a GUI around this service.
services.udisks2

# As far as I could tell only required by the users settings menu.
services.accounts-daemon

# Used to determine your location, used in e.g. GNOME Maps.
services.geoclue2

# Assistive Technology Service Provider Interface,
# a framework to integrate accessibility functions in applications.
services.gnome3.at-spi2-core

# By using the evolution-data-server, other GNOME applications
# are integrating with Evolution.
services.gnome3.evolution-data-server

# These speak for themselves.
services.gnome3.gnome-documents
services.gnome3.gnome-online-accounts
services.gnome3.gnome-user-share

# Necessary for Nautilus to have the ability to automount e.g. USB sticks.
services.gnome3.gvfs

# GUI for PGP keys, works in combination with Gnome keyring.
services.gnome3.seahorse

# A quick previewer for Nautilus.
services.gnome3.sushi

# Tracker is a search engine, search tool and metadata storage system. 
services.gnome3.tracker

# Required by the sound mechnisms of Gnome.
hardware.pulseaudio

# Backend used in e.g. Empathy, the chat client.
services.telepathy

# If enabled, Gnome has integration for it in the top bar.
networking.networkmanager

# If enabled, the bluetooth settings menu can be used.
hardware.bluetooth
```

In my case for example, only having polkit, gvfs and pulseaudio will suffice. So maybe it would be better to have a setting that determines whether they should be enabled by default? Like environment.gnome3.includeOptional, which would then include pkgs.gnome3.optionalPackages and enable these services.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/10241
