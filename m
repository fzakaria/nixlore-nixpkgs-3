From: "TomSmeets" <TomSmeets@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] networkmanager service: support changing the mac-address
Date: Fri, 03 Mar 2017 21:59:00 +0000
Message-ID: <23464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23464
X-GitHub-Login: TomSmeets
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Setting the MAC-address with `networking.interfaces.wlan0.macAddress` does not work when using `networking.networkmanager`.

###### Things done
This commit introduces these options: `networking.networkmanager.wifi.macAddress`
and `networking.networkmanager.ethernet.macAddress`

Which can be set to these possible values
  * "XX:XX:XX:XX:XX:XX": set the MAC address of the interface.
  * "permanent": use the permanent MAC address of the device.
  * "preserve": don’t change the MAC address of the device upon activation.
  * "random": generate a randomized value upon each connect.
  * "stable": generate a stable, hashed MAC address.

See https://blogs.gnome.org/thaller/2016/08/26/mac-address-spoofing-in-networkmanager-1-4-0/ for more information

###### Notes
The networkmanager service has to be restarted after changing these settings.
This can be done by calling:
```shell
systemctl restart network-manager.service
```

Is it possible to do this automatically?

---

- [x] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/23464
base-commit: d093c111ea4bd8e3387ec217a8f23b91e952c2d3
