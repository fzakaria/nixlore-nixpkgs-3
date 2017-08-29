From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `systemctl --wait` does not work for user services
Date: Tue, 29 Aug 2017 12:54:44 +0000
Message-ID: <28687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28687
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Using `systemctl --wait` fails for user services when not using socket activated session DBus. May be related to #15653.

### Steps to reproduce

In a fresh 17.03 [VirtualBox appliance](https://d3g5gsiof5omrk.cloudfront.net/nixos/17.03/nixos-17.03.1769.da2159dafb/nixos-17.03.1769.da2159dafb-x86_64-linux.ova) add

    systemd.user.services.sleep-test = {
      description = "Sleep for 5 seconds";
      serviceConfig = {
        Type = "oneshot";
        ExecStart = "/run/current-system/sw/bin/sleep 5";
      };
    };

Then, leaving the default `services.dbus.socketActivated = false`:

    [demo@nixos:~]$ date ; systemctl --wait --user start sleep-test ; date
    Tue Aug 29 12:38:00 UTC 2017
    Failed to enable subscription: Process org.freedesktop.systemd1 exited with status 1
    Tue Aug 29 12:38:00 UTC 2017
    [demo@nixos:~]$

and after adding `services.dbus.socketActivated = true`:

    [demo@nixos:~]$ date ; systemctl --wait --user start sleep-test ; date
    Tue Aug 29 12:40:27 UTC 2017
    Tue Aug 29 12:40:32 UTC 2017
    [demo@nixos:~]$

## Technical details

* System: 17.03.1769.da2159dafb (Gorilla)
* Nix version: nix-env (Nix) 1.11.13

---
GitHub: https://github.com/NixOS/nixpkgs/issues/28687
