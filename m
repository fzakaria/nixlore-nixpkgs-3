From: "ivan" <ivan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: prometheus-node-exporter.service does not start
Date: Mon, 17 Jun 2019 22:15:26 +0000
Message-ID: <63383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63383
X-GitHub-Login: ivan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

prometheus-node-exporter does not start on NixOS master.

This regressed quite recently, maybe by the latest staging merge or systemd upgrade.

### Steps to reproduce

Use nixos master, add

```
  services.prometheus.exporters.node = {
    port = 9100;
    enable = true;
  };
```

to configuration, rebuild, observe:

```
Jun 17 22:01:58 HOST systemd[1]: Started prometheus-node-exporter.service.
Jun 17 22:01:58 HOST node_exporter[789]: node_exporter: error: unexpected Group=nobody, try --help
Jun 17 22:01:58 HOST systemd[1]: prometheus-node-exporter.service: Main process exited, code=exited, status=1/FAILURE
Jun 17 22:01:58 HOST systemd[1]: prometheus-node-exporter.service: Failed with result 'exit-code'.
Jun 17 22:01:58 HOST systemd[1]: prometheus-node-exporter.service: Service RestartSec=100ms expired, scheduling restart.
Jun 17 22:01:58 HOST systemd[1]: prometheus-node-exporter.service: Scheduled restart job, restart counter is at 5.
Jun 17 22:01:58 HOST systemd[1]: Stopped prometheus-node-exporter.service.
Jun 17 22:01:58 HOST systemd[1]: prometheus-node-exporter.service: Start request repeated too quickly.
Jun 17 22:01:58 HOST systemd[1]: prometheus-node-exporter.service: Failed with result 'exit-code'.
Jun 17 22:01:58 HOST systemd[1]: Failed to start prometheus-node-exporter.service.```
```

## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.

It's hanging on something, but I'm running master 4ef13060f40b3aabc6aa250335fbbfdfc26c5a8b

---
GitHub: https://github.com/NixOS/nixpkgs/issues/63383
