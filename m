From: "chexxor" <chexxor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: virt-manager package: Error launching. "Missing or misconfigured D-Bus session bus daemon"
Date: Sat, 05 Apr 2014 19:36:23 +0000
Message-ID: <1119.c39648622@nixpkgs.nixlore.dev>
In-Reply-To: <1119@nixpkgs.nixlore.dev>
References: <1119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1119#issuecomment-39648622
X-GitHub-Login: chexxor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am using a NixOS VM to test the original issue again, on the NixPkgs unstable channel (`http://nixos.org/channels/nixpkgs-unstable`).

I believe virt-manager is an X-based app, so I added a window manager to my system (XFCE). When I tried to run virt-manager, I got the DBus error again. I saw some other people's `configuration.nix` files referencing DBus and GConf, as follows, so I copied that into my `configuration.nix` file, like this:

```
    services.xserver.enable = true;
    services.xserver.desktopManager.xfce.enable = true;
    services.dbus.enable = true;
    services.dbus.packages = [
        pkgs.libvirt
        pkgs.virtmanager
        pkgs.gnome.GConf
    ];
```

With a configuration like this, and with the `virtmanager` package installed into my user profile, I was able to start virt-manager. I haven't tested its functionality, but if that becomes a problem, we can make a separate issue.

I _do_ get a few errors when starting it, however:

```
    ** (virt-manager:1629): WARNING **: Trying to register gtype 'GMountMountFlags' as enum when in fact it is of type 'GFlags'

    ** (virt-manager:1629): WARNING **: Trying to register gtype 'GDriveStartFlags' as enum when in fact it is of type 'GFlags'

    ** (virt-manager:1629): WARNING **: Trying to register gtype 'GSocketMsgFlags' as enum when in fact it is of type 'GFlags'
```

(Note: It looks like my `.nix-defexprs` does not contain PR https://github.com/NixOS/nixpkgs/pull/2015 )

Edit:

I'm getting an error when trying to make a new connection: 

```
    Unable to connect to libvirt. Verify that the 'libvirtd' daemon is running
```

Any idea how to do that? Must I install the "libvirt" package and manually start it?
