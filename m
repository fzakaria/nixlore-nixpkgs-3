From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] iio-sensor-proxy: init at 2.2 and nixos module
Date: Wed, 27 Jul 2016 15:21:52 +0000
Message-ID: <17303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17303
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

This PR adds support for `iio-sensor-proxy` used by GNOME v3 and others for reading data from the accelerometer, gps, compass and similar sensors built into some relatively recent laptops.

This allows the computer to automatically rotate the screen, turn the brightness up/down in response to ambient light and so on.

Additionally, there is a NixOS module exposed via `hardware.sensor.iio` for enabling services, udev rules and dbus services.

Now, while everything installs, can be configured and runs, ~~no events are actually being sent, so that needs to be sorted before this is merged, but I really wanted to see if this is the correct way of doing something like this. Specifically with regards to creating a new namespace under `hardware.sensor`~~, but due to kernel issues in 4.9.x some hardware requires a suspend/resume cycle before events are being sent.

On kernel 4.10 everything is fine!

###### Things done
- [X] Tested using sandboxing
  ([nix.useChroot](http://nixos.org/nixos/manual/options.html#opt-nix.useChroot) on NixOS,
    or option `build-use-chroot` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
  - [X] NixOS
- [X] Tested execution of all binary files (usually in `./result/bin/`)
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/17303
base-commit: 447ba918588604d2a5da9e4f1573e89df086a747
