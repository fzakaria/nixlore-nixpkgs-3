From: "anderspapitto" <anderspapitto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: systemd.user.services.<name>.startAt no longer works
Date: Fri, 21 Aug 2015 06:05:32 +0000
Message-ID: <9382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9382
X-GitHub-Login: anderspapitto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the `startAt` attribute inside a user-level systemd service seems to be ignored. I have three observations to suggest this. With this snippet from configuration.nix (service details aren't important, just added for concreteness)
```
  systemd.user.services = {
          ...
          serviceConfig = {
            Type = "oneshot";
            ExecStart = pkgs.writeScript "battery_check.sh" ''
              #!${pkgs.bash}/bin/bash
              . ${config.system.build.setEnvironment}
              . <(udevadm info -q property -p /sys/class/power_supply/BAT0 |
                  grep -E 'POWER_SUPPLY_(CAPACITY|STATUS)=')
              if [[ $POWER_SUPPLY_STATUS = Discharging && $POWER_SUPPLY_CAPACITY -lt 15 ]];
              then notify-send -u critical "Battery is low: $POWER_SUPPLY_CAPACITY";
              fi
            '';
          };
          startAt = "*:00/5";
        };
```
If I run `systemctl --user list-unit-files`, I see battery_check.service, but no corresponding timer.

If I run `find /nix/store -name '*battery_check*'`, I again see the .service file, but no timer file.

If I remove the startAt line and run `nixos-rebuild switch`, I can see from the output that no new environment is being built.

I'm pretty sure that this functionality used to work several months ago, when I created this unit definition.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/9382
