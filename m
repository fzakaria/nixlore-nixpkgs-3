From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: virt-manager package: Error launching. "Missing or misconfigured D-Bus session bus daemon"
Date: Sun, 06 Apr 2014 08:42:11 +0000
Message-ID: <1119.c39662332@nixpkgs.nixlore.dev>
In-Reply-To: <1119@nixpkgs.nixlore.dev>
References: <1119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1119#issuecomment-39662332
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FYI:

virt-manager works for me and I don't need these:

```
    services.dbus.enable = true;
    services.dbus.packages = [
        pkgs.libvirt
        pkgs.virtmanager
        pkgs.gnome.GConf
    ];
```

(Could it be because I'm running KDE and not XFCE (like @chexxor)??)

All that _should_ be needed is

```
  virtualisation.libvirtd.enable = true;
  users.extraUsers.bob = {
    extraGroups = [ "libvirtd" ];  # to be able to interact with libvirtd (using 'root' isn't really an option)
  };
  environment.systemPackages = [ pkgs.virtmanager ];  # could also be installed in user profile
```

Usage of the "libvirtd" group is documented in "man configuration.nix", if you look up virtualisation.libvirtd.enable.
