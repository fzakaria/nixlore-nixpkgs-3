From: "DamienCassou" <DamienCassou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: TLP: Warning: tlp.service is not enabled
Date: Mon, 09 Nov 2015 13:03:12 +0000
Message-ID: <10919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10919
X-GitHub-Login: DamienCassou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When reading the output of `sudo tlp stat`, I get

```
[...]
+++ System Status
TLP power save = enabled
***Warning: tlp.service is not enabled -- invoke "systemctl enable tlp.service" to correct this!
***Warning: tlp-sleep.service is not enabled -- invoke "systemctl enable tlp-sleep.service" to correct this!
```

But these services seem active:

```
$ systemctl status tlp.service
● tlp.service - TLP system startup/shutdown
   Loaded: loaded (/nix/store/2jkb3iacfpvq6pwshd5qlrb224gk0qv1-unit-tlp.service/tlp.service)
   Active: active (exited) since lun. 2015-11-09 09:58:15 ART; 3min 38s ago
  Process: 7401 ExecStart=/nix/store/cdcz9460sqhn35mrw1d68x37y6k4s1wy-tlp-0.8/bin/tlp init start (code=exited, status=0/SUCCESS)
 Main PID: 7401 (code=exited, status=0/SUCCESS)

nov. 09 09:58:15 luz3 systemd[1]: Starting TLP system startup/shutdown...
nov. 09 09:58:15 luz3 tlp[7401]: Loading kernel modules...done.
nov. 09 09:58:15 luz3 tlp[7401]: Applying power save settings...done.
nov. 09 09:58:15 luz3 tlp[7401]: Setting battery charge thresholds...done.
nov. 09 09:58:15 luz3 systemd[1]: Started TLP system startup/shutdown.
```

Moreover, executing the recommended command does not work:

```
$ systemctl enable tlp.service
Failed to execute operation: No such file or directory
```

In my `configuration.nix`, I activated tlp with

```
  services = {
    tlp = {
      enable = true;
    };
   [...]
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/10919
