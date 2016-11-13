From: "markus1189" <markus1189@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Add custom bluetooth configuration (bluez)
Date: Sun, 13 Nov 2016 10:16:15 +0000
Message-ID: <20377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20377
X-GitHub-Login: markus1189
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Is there a way to specify additional configuration options for bluetooth? 

In other distributions that would be done via `/etc/bluetooth/main.conf` but it seems like this file is not used by `bluetoothd` in NixOS.

Some analysis: 
- `man bluetoothd` also says that the global configuration file lies under `/nix/store/1y10j7yy40c6wgywavbn3xa2wwim2pnp-bluez-5.40/etc/bluetooth/main.conf`.

- I guess this is due to https://github.com/NixOS/nixpkgs/blob/bccd75094fd/pkgs/os-specific/linux/bluez/bluez5.nix#L39.

I want to add the following to the configuration for bluetooth:

```
[General]
ControllerMode = bredr
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/20377
