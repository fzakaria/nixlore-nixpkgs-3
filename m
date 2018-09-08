From: "gbuisson" <gbuisson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Jackett is broken: Incorrect Mono Version
Date: Sat, 08 Sep 2018 15:09:05 +0000
Message-ID: <46371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/46371
X-GitHub-Login: gbuisson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description


```bash
journalctl -f -u jackett

Sep 08 15:01:06 *** Jackett[24996]: 09-08 15:01:06 Info mono version: 5.0.1.1 (2017-02/5077205 Sat Sep  1 11:08:28 UTC 2018)
Sep 08 15:01:06 *** Jackett[24996]: 09-08 15:01:06 Error A minimum Mono version of 5.8 is required. Please update to the latest version from http://www.mono-project.com/download/
Sep 08 15:01:06 *** systemd[1]: jackett.service: Main process exited, code=exited, status=1/FAILURE
Sep 08 15:01:06 *** systemd[1]: jackett.service: Failed with result 'exit-code'.
Sep 08 15:01:06 *** systemd[1]: jackett.service: Service RestartSec=100ms expired, scheduling restart.
Sep 08 15:01:06 *** systemd[1]: jackett.service: Scheduled restart job, restart counter is at 5.
Sep 08 15:01:06 *** systemd[1]: Stopped Jackett.
Sep 08 15:01:06 *** systemd[1]: jackett.service: Start request repeated too quickly.
Sep 08 15:01:06 *** systemd[1]: jackett.service: Failed with result 'exit-code'.
Sep 08 15:01:06 *** systemd[1]: Failed to start Jackett.
```

### Steps to reproduce



## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.

```bash
 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.43, NixOS, 19.03pre151837.ca2ba44cab4 (Koi)`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.1`
 - channels(root): `"nixos-19.03pre151837.ca2ba44cab4"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/46371
