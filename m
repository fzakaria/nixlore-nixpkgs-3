From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Grafana service broken in master
Date: Sun, 06 Mar 2016 19:25:17 +0000
Message-ID: <13718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13718
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Basic info
- Kernel: Linux talisa 4.3.6 #1-NixOS SMP Fri Feb 19 22:35:24 UTC 2016 x86_64 GNU/Linux
- System: 16.09pre78286.0bf8a1a (Emu)
- Nix version: nix-env (Nix) 1.11.2
- Nixpkgs version: "16.09pre78286.0bf8a1a"
## Describe your issue here

Grafana (`services.grafana.enable = true`) doesn't work anymore. It worked fine in 16.03pre77568.40c586b, but as of 16.09pre78286.0bf8a1a (Emu) it fails to start:

```
$ systemctl status grafana
● grafana.service - Grafana Service Daemon
   Loaded: loaded (/nix/store/szvqf6x8fmis1r4vc4j0pqrpgdhnljzh-unit-grafana.service/grafana.service; bad; vendor preset: enabled)
   Active: failed (Result: exit-code) since Sun 2016-03-06 19:57:32 CET; 20min ago
  Process: 666 ExecStart=/nix/store/xr947jw82kjjx9xgqq2imybkirdwy2vq-go1.5-grafana-v2.6.0-bin/bin/grafana -homepath /var/lib/grafana (code=exited, status=1/FAILURE)
  Process: 587 ExecStartPre=/nix/store/dvk2jg3g94g9vkwqzg7bhcn6fbvgilx9-unit-script/bin/grafana-pre-start (code=exited, status=0/SUCCESS)
 Main PID: 666 (code=exited, status=1/FAILURE)

Mar 06 19:57:29 talisa systemd[1]: Starting Grafana Service Daemon...
Mar 06 19:57:31 talisa systemd[1]: Started Grafana Service Daemon.
Mar 06 19:57:32 talisa grafana[666]: 2016/03/06 19:57:32 [log.go:75 Fatal()] [E] Failed to detect generated css or javascript files in static root (%!s(MISSING)), have you executed default grunt task?
Mar 06 19:57:32 talisa systemd[1]: grafana.service: Main process exited, code=exited, status=1/FAILURE
Mar 06 19:57:32 talisa systemd[1]: grafana.service: Unit entered failed state.
Mar 06 19:57:32 talisa systemd[1]: grafana.service: Failed with result 'exit-code'.
```

Does anyone know how to fix it?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/13718
