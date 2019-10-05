From: "fx-chun" <fx-chun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: CUPS Printers not found in GTK applications
Date: Sat, 05 Oct 2019 04:05:08 +0000
Message-ID: <69559.c538614112@nixpkgs.nixlore.dev>
In-Reply-To: <69559@nixpkgs.nixlore.dev>
References: <69559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/69559#issuecomment-538614112
X-GitHub-Login: fx-chun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@worldofpeace Yes -- no options appear in the print dialog for `evince` or `firefox` even after setting `programs.system-config-printer.enable`:

![](https://i.imgur.com/rZQJkBj.png)

`system-config-printer` does list the printer as expected:
![](https://i.imgur.com/mWfgDP9.png)

I am not using the configuration listed in the original report. Relevant part of my config:
```nix
  services.printing.enable = true;
  services.printing.browsing = true;
  services.printing.drivers =
      with pkgs; [
      gutenprint
      gutenprintBin
      samsung-unified-linux-driver_1_00_36
      ];
  services.samsung-unified-linux-driver_1_00_36.enable = true;
  programs.system-config-printer.enable = true;
```
System information:
```
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.76, NixOS, 20.03.git.7ff17ce (Markhor)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3`
 - channels(root): `"nixos-19.09pre191505.7d5375ebf4c"`
 - channels(noneucat): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
No activity on DBus related to printing while I interact with it:
```
~ % dbus-monitor --session "interface='org.fedoraproject.Config.Printing'"
signal time=1570247967.542757 sender=org.freedesktop.DBus -> destination=:1.34 serial=2 path=/org/freedesktop/DBus; interface=org.freedesktop.DBus; member=NameAcquired
   string ":1.34"
signal time=1570247967.542786 sender=org.freedesktop.DBus -> destination=:1.34 serial=4 path=/org/freedesktop/DBus; interface=org.freedesktop.DBus; member=NameLost
   string ":1.34"
```
