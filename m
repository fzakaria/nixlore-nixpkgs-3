From: "joelmo" <joelmo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Systemd user timers will not start
Date: Tue, 14 Feb 2017 22:12:30 +0000
Message-ID: <22807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22807
X-GitHub-Login: joelmo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I have used systemds user times for a long time, now they are failing to start.
I get this message: backup.timer: Failed to enter waiting state: Operation not permitted

This is the code from my config and there is an accompanying systemd.user.services.backup unit to this:
```
      systemd.user.timers.backup = {
        wantedBy = [ "default.target" ];
        timerConfig = {
          OnCalendar = "*-*-* 22:00:00";
          Persistent = "true";
          WakeSystem = "true";
        };
      };
```
## Technical details

* System: (NixOS: `nixos-version`, Ubuntu/Fedora: `lsb_release -a`, ...)
17.03pre100896.4450327
* Nixpkgs version: (run `nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion`)
17.03pre100896.4450327

---
GitHub: https://github.com/NixOS/nixpkgs/issues/22807
