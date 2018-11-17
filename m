From: "coretemp" <coretemp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Prometheus bandwidth monitoring
Date: Sat, 17 Nov 2018 18:47:30 +0000
Message-ID: <50518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/50518
X-GitHub-Login: coretemp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
I wanted to do the simplest thing possible: keeping track how much bytes/second are sent over a longer period of time, but it appears that this functionality is not part of Prometheus on 18.09. Is that correct?

Relevant configuration:
```
    exporters = {
    node = {
      enable = true;
      enabledCollectors = ["snmp"     "conntrack"      "diskstats"      "entropy"      "filefd"      "filesystem"      "loadavg"      "mdadm"      "meminfo"      "netdev"      "netstat"      "stat"      "time"
      "vmstat"      "systemd"      "logind"      "interrupts"      "ksmd"    ];
    };
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/50518
