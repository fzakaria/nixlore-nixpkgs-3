From: "fubarbaz" <fubarbaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Bluetooth doesn't work
Date: Tue, 03 Jan 2017 08:04:23 +0000
Message-ID: <21604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21604
X-GitHub-Login: fubarbaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://nixos.org/wiki/Bluetooth (the out of date wiki) says:
```
hardware.bluetooth.enable = true;
```
is enough to make Bluetooth work. 

This is not the case: 
```
● dbus-org.bluez.service - Bluetooth Service
   Loaded: loaded (/nix/store/sp89f27awjh8qm56024zhixyd89bkhdi-unit-dbus-org.bluez.service/dbus-org.bluez.service; static; vendor preset: enabled)
      Active: failed (Result: exit-code) since Tue 2017-01-03 08:54:11 CET; 17ms ago
        Process: 6646 ExecStart=/nix/store/2bh8qhig0908shgch7hq56kias9pbzw5-bluez-5.40/bin/bluetoothd -n (code=exited, status=1/FAILURE)
         Main PID: 6646 (code=exited, status=1/FAILURE)

Jan 03 08:54:11 node1 systemd[1]: Starting Bluetooth Service...
Jan 03 08:54:11 node1 bluetoothd[6646]: bluetoothd[6646]: Bluetooth daemon 5.40
Jan 03 08:54:11 node1 bluetoothd[6646]: Bluetooth daemon 5.40
Jan 03 08:54:11 node1 bluetoothd[6646]: D-Bus setup failed: Connection ":1.120" is not allowed to own the service "org.bluez" due to security policies in the configuration file
Jan 03 08:54:11 node1 bluetoothd[6646]: bluetoothd[6646]: Unable to get on D-Bus
Jan 03 08:54:11 node1 systemd[1]: dbus-org.bluez.service: Main process exited, code=exited, status=1/FAILURE
Jan 03 08:54:11 node1 systemd[1]: Failed to start Bluetooth Service.
Jan 03 08:54:11 node1 systemd[1]: dbus-org.bluez.service: Unit entered failed state.
Jan 03 08:54:11 node1 systemd[1]: dbus-org.bluez.service: Failed with result 'exit-code'.
warning: error(s) occurred while switching to the new configuration
```

`16.09.git.741213d (Flounder)`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/21604
