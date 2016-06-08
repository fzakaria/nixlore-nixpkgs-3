From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: The hydra module in Nixpkgs doesn't honor the "port" option
Date: Wed, 08 Jun 2016 19:56:53 +0000
Message-ID: <16074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16074
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
# nixos-option services.hydra.port
Value:
8080

# systemctl status hydra-server.service  
● hydra-server.service
   Loaded: loaded (/nix/store/vca1ggrsj7krp4jzcqxb8s39y2bjya5k-unit-hydra-server.service/hydra-server.service; bad; vendor preset: enabled)
   Active: active (running) since Wed 2016-06-08 21:24:23 CEST; 30min ago
 Main PID: 1392 (starman master )
   CGroup: /system.slice/hydra-server.service
           ├─1392 starman master
           ├─1406 starman worker
           ├─1407 starman worker
           ├─1408 starman worker
           ├─1409 starman worker
           └─1410 starman worker

Jun 08 21:24:25 hydra hydra-server[1392]: Unknown option: f
Jun 08 21:24:28 hydra hydra-server[1392]: [warn] Unicode::Encoding plugin is auto-applied, please remove this from your appclass and make sure to define "encoding" config
Jun 08 21:24:39 hydra hydra-server[1392]: DEPRECATION WARNING: The Regex dispatch type is deprecated.
Jun 08 21:24:39 hydra hydra-server[1392]:   It is recommended that you convert Regex and LocalRegex
Jun 08 21:24:39 hydra hydra-server[1392]:   methods to Chained methods. at /nix/store/ykp208nmg541lrsqbi621ba62nlm109f-hydra-perl-deps/lib/perl5/site_perl/5.22.2/Catalyst/DispatchType/Regex.pm line 210.
Jun 08 21:24:47 hydra hydra-server[1392]: 2016/06/08-21:24:47 Starman::Server (type Net::Server::PreFork) starting! pid(1392)
Jun 08 21:24:47 hydra hydra-server[1392]: Resolved [*]:3000 to [0.0.0.0]:3000, IPv4
Jun 08 21:24:47 hydra hydra-server[1392]: Binding to TCP port 3000 on host 0.0.0.0 with IPv4
Jun 08 21:24:47 hydra hydra-server[1392]: Setting gid to "122 122 122"
Jun 08 21:24:47 hydra hydra-server[1392]: Starman: Accepting connections at http://*:3000/
```

The `hydra-server` listens on port 3000 regardless of what I configure.

Ping @domenkozar.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/16074
