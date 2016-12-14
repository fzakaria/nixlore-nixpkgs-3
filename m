From: "kierdavis" <kierdavis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ntpd.service does not shut down cleanly
Date: Wed, 14 Dec 2016 00:27:33 +0000
Message-ID: <21136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21136
X-GitHub-Login: kierdavis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

When trying to run `systemctl stop ntpd.service` (either directly, or indirectly e.g. as part of the shutdown process) for the first time after boot, the command will wait for 90 seconds, then presumably kill the process. Output in `journalctl -x` when doing this:

```
Dec 14 00:06:31 ouroboros sudo[4324]: pam_unix(sudo:session): session opened for user root by (uid=0)
Dec 14 00:06:31 ouroboros systemd[1]: Stopping NTP Daemon...
Dec 14 00:08:01 ouroboros systemd[1]: ntpd.service: State 'stop-sigterm' timed out. Killing.
Dec 14 00:08:01 ouroboros systemd[1]: ntpd.service: Killing process 1069 (ntpd) with signal SIGKILL.
Dec 14 00:08:01 ouroboros systemd[1]: ntpd.service: Main process exited, code=killed, status=31/SYS
Dec 14 00:08:01 ouroboros systemd[1]: Stopped NTP Daemon.
Dec 14 00:08:01 ouroboros systemd[1]: ntpd.service: Unit entered failed state.
Dec 14 00:08:01 ouroboros systemd[1]: ntpd.service: Failed with result 'signal'.
Dec 14 00:08:01 ouroboros sudo[4324]: pam_unix(sudo:session): session closed for user root
```

During the period that systemd is waiting for the service to exit cleanly, `ps afx` reports that the `ntpd` process is actually defunct.

However, after `systemctl stop ntpd.service` finally completes, the service can then be started and stopped without any failures.

### Steps to reproduce

* Boot the system
* `systemctl stop ntpd.service`

## Technical details

* System: NixOS 17.03pre96925.1c50bdd (Gorilla)
* Nix version: nix-env (Nix) 1.11.4
* Nixpkgs version: 17.03pre96925.1c50bdd

---
GitHub: https://github.com/NixOS/nixpkgs/issues/21136
