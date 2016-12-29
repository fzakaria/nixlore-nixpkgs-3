From: "chris-martin" <chris-martin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Riemann-tools service could use more options
Date: Thu, 29 Dec 2016 21:03:16 +0000
Message-ID: <21506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21506
X-GitHub-Login: chris-martin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently there are options

* `services.riemann-tools.enableHealth`
* `services.riemann-tools.riemannHost`

At the moment I'm really wishing there were a `riemannPort` option as well.

Though ideally I think we could support all of these:
```
  -h, --host=<s>              Riemann host (default: 127.0.0.1)
  -p, --port=<i>              Riemann port (default: 5555)
  -e, --event-host=<s>        Event hostname
  -i, --interval=<i>          Seconds between updates (default: 5)
  -t, --tag=<s>               Tag to add to events
  -l, --ttl=<i>               TTL for events
  -a, --attribute=<s>         Attribute to add to the event
  -m, --timeout=<i>           Timeout (in seconds) when waiting for acknowledgements (default: 30)
  -c, --tcp, --no-tcp         Use TCP transport instead of UDP (improves reliability, slight overhead. (Default: true)
  -u, --cpu-warning=<f>       CPU warning threshold (fraction of total jiffies) (default: 0.9)
  -r, --cpu-critical=<f>      CPU critical threshold (fraction of total jiffies) (default: 0.95)
  -d, --disk-warning=<f>      Disk warning threshold (fraction of space used) (default: 0.9)
  -s, --disk-critical=<f>     Disk critical threshold (fraction of space used) (default: 0.95)
  -o, --load-warning=<i>      Load warning threshold (load average / core) (default: 3)
  --load-critical=<i>         Load critical threshold (load average / core) (default: 8)
  -y, --memory-warning=<f>    Memory warning threshold (fraction of RAM) (default: 0.85)
  --memory-critical=<f>       Memory critical threshold (fraction of RAM) (default: 0.95)
  -k, --checks=<s+>           A list of checks to run. (Default: cpu, load, memory, disk)
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/21506
