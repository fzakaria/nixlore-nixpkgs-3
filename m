From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Bluetooth not working (DBus permission issue)
Date: Fri, 02 Dec 2016 19:10:46 +0000
Message-ID: <20864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20864
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

On rebuilds and boots after `hardware.bluetooth.enable` is set to `true`:
```
warning: the following units failed: dbus-org.bluez.service

● dbus-org.bluez.service - Bluetooth Service
   Loaded: loaded (/nix/store/4dndnjnk0pl2lxdypc4m6p3lk4kx7gpx-unit-dbus-org.bluez.service/dbus-org.bluez.service; static; vendor preset: enabled)
   Active: failed (Result: exit-code) since Fri 2016-12-02 19:05:18 GMT; 23ms ago
  Process: 1363 ExecStart=/nix/store/jbcf5za79gvhllayq9pzn1v15c96gvh0-bluez-5.40/bin/bluetoothd -n (code=exited, status=1/FAILURE)
 Main PID: 1363 (code=exited, status=1/FAILURE)
   Status: "Starting up"

Dec 02 19:05:18 computer systemd[1]: Starting Bluetooth Service...
Dec 02 19:05:18 computer bluetoothd[1363]: bluetoothd[1363]: Bluetooth daemon 5.40
Dec 02 19:05:18 computer bluetoothd[1363]: Bluetooth daemon 5.40
Dec 02 19:05:18 computer bluetoothd[1363]: D-Bus setup failed: Connection ":1.252" is not allowed to own the service "org.bluez" due to security policies in the configuration file
Dec 02 19:05:18 computer bluetoothd[1363]: bluetoothd[1363]: Unable to get on D-Bus
Dec 02 19:05:18 computer systemd[1]: dbus-org.bluez.service: Main process exited, code=exited, status=1/FAILURE
Dec 02 19:05:18 computer systemd[1]: Failed to start Bluetooth Service.
Dec 02 19:05:18 computer systemd[1]: dbus-org.bluez.service: Unit entered failed state.
Dec 02 19:05:18 computer systemd[1]: dbus-org.bluez.service: Failed with result 'exit-code'.
```


### Steps to reproduce

Set `hardware.bluetooth.enable` to `true`, `nixos-rebuild switch`


## Technical details

* System: 16.09.1135.b833b10 (Flounder)
* Nix version: nix-env (Nix) 1.11.4
* Nixpkgs version: "16.09.1135.b833b10"

---
GitHub: https://github.com/NixOS/nixpkgs/issues/20864
