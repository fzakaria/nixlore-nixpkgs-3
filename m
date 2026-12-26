From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/47] treewide: enable structuredAttrs for go packages requiring ldflags changes
Date: Sat, 26 Dec 2026 02:14:36 +0000
Message-ID: <606552.c8082205972@nixpkgs.nixlore.dev>
In-Reply-To: <606552@nixpkgs.nixlore.dev>
References: <606552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606552#issuecomment-8082205972
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 606552`
Commit: `b5e978efb180326376a453b64343f0978ae46748`

---
### `x86_64-linux`

  ❌ 4 packages failed to build:

- apko
- llama-swap-minimal
- pint
- llama-swap

  ✅ 55 packages built:

- alist
- bomly
- codecrafters-cli
- codegrab
- corerad
- fastly
- fluvio
- bark-server
- fulcio
- git-get
- gomi
- bom
- betteralign
- gotmplfmt-hugo
- holos
- immich-go
- kdigger
- krew
- airlift
- kubernetes-helm
- lazyhetzner
- chart-testing
- grype
- manifest-tool
- melange
- openhue-cli
- forgejo
- orchard
- payme
- pingu
- process-compose
- prometheus-chrony-exporter
- prometheus-tibber-exporter
- lightning-terminal
- rekor-cli
- rekor-server
- seaweedfs
- spiffe-vault
- starboard
- syft
- symfony-cli
- tcld
- telepresence2
- traefik
- vexctl
- witr
- yamlfmt
- argocd
- forgejo-lts
- openlist
- backrest
- grummage
- sbomnix
- kube-diagrams
- aptakube

---

Error logs: `x86_64-linux`

apko
<pre>2026/12/26 00:02:34 INFO installing b (1)
2026/12/26 00:02:34 INFO installing b-dev (1)
2026/12/26 00:02:34 INFO Building 2 layers with budget 2
2026/12/26 00:02:34 INFO   layer[0]:
2026/12/26 00:02:34 INFO     - a=1
2026/12/26 00:02:34 INFO   layer[1]:
2026/12/26 00:02:34 INFO     - b=1
2026/12/26 00:02:34 INFO     - b-dev=1
2026/12/26 00:02:34 INFO installing a (1)
2026/12/26 00:02:34 INFO installing b (1)
2026/12/26 00:02:34 INFO installing b-dev (1)
2026/12/26 00:02:34 INFO Building 2 layers with budget 2
2026/12/26 00:02:34 INFO   layer[0]:
2026/12/26 00:02:34 INFO     - a=1
2026/12/26 00:02:34 INFO   layer[1]:
2026/12/26 00:02:34 INFO     - b=1
2026/12/26 00:02:34 INFO     - b-dev=1
FAIL
FAIL	chainguard.dev/apko/pkg/build	37.016s
FAIL</pre>

llama-swap-minimal
<pre>ok  	github.com/mostlygeek/llama-swap/internal/capcompat	0.050s
ok  	github.com/mostlygeek/llama-swap/internal/chain	0.018s
ok  	github.com/mostlygeek/llama-swap/internal/config	1.224s
ok  	github.com/mostlygeek/llama-swap/internal/docagent	0.365s
ok  	github.com/mostlygeek/llama-swap/internal/event	0.771s
ok  	github.com/mostlygeek/llama-swap/internal/hint	0.128s
ok  	github.com/mostlygeek/llama-swap/internal/hw	0.010s
ok  	github.com/mostlygeek/llama-swap/internal/logmon	0.021s
ok  	github.com/mostlygeek/llama-swap/internal/matrix	0.015s
ok  	github.com/mostlygeek/llama-swap/internal/mcptools	0.058s
ok  	github.com/mostlygeek/llama-swap/internal/mcptools/sourcecode	0.040s
ok  	github.com/mostlygeek/llama-swap/internal/perf	0.130s
--- FAIL: TestSysfs_PowerAndUtilFromDeltas (0.41s)
    sysfs_linux_test.go:172:
        	Error Trace:	/build/source/internal/perf/monitor/sysfs_linux_test.go:172
        	Error:      	Max difference between 150 and 144.23889922858598 allowed is 1, but difference was 5.761100771414021
        	Test:       	TestSysfs_PowerAndUtilFromDeltas
FAIL
FAIL	github.com/mostlygeek/llama-swap/internal/perf/monitor	2.218s
FAIL</pre>

pint
<pre>            +pint_problems
             # HELP pint_prometheus_cache_capacity The capacity of Prometheus query cache.
             # TYPE pint_prometheus_cache_capacity gauge
             pint_prometheus_cache_capacity{name=&quot;prom1&quot;}

            FAIL: tests/0057_watch_metrics_prometheus_ignore.txt:9: curl.txt and metrics.txt differ
            http server prometheus shutting down
            [background] bash -x ./test.sh: exit status 0
            [stderr]
            + sleep 3
            + curl -s http://127.0.0.1:6057/metrics
            + grep pint_
            + perl -pe &#x27;s/^([a-zA-Z].+)[ ]([0-9\.\-\+eE]+)$/\1/g&#x27;
            + cat pint.pid
            + xargs kill

2026/12/26 00:13:12 WARN Bug: unknown rule state path=&quot;test.yaml ~&gt; &quot; line=0 name=&quot;&quot;
FAIL
FAIL	github.com/cloudflare/pint/cmd/pint	226.633s
FAIL</pre>

llama-swap
<pre>ok  	github.com/mostlygeek/llama-swap/internal/capcompat	0.120s
ok  	github.com/mostlygeek/llama-swap/internal/chain	0.004s
ok  	github.com/mostlygeek/llama-swap/internal/config	2.356s
ok  	github.com/mostlygeek/llama-swap/internal/docagent	0.121s
ok  	github.com/mostlygeek/llama-swap/internal/event	0.375s
ok  	github.com/mostlygeek/llama-swap/internal/hint	0.002s
ok  	github.com/mostlygeek/llama-swap/internal/hw	0.008s
ok  	github.com/mostlygeek/llama-swap/internal/logmon	0.021s
ok  	github.com/mostlygeek/llama-swap/internal/matrix	0.008s
ok  	github.com/mostlygeek/llama-swap/internal/mcptools	0.004s
ok  	github.com/mostlygeek/llama-swap/internal/mcptools/sourcecode	0.011s
ok  	github.com/mostlygeek/llama-swap/internal/perf	0.290s
--- FAIL: TestSysfs_PowerAndUtilFromDeltas (0.12s)
    sysfs_linux_test.go:172:
        	Error Trace:	/build/source/internal/perf/monitor/sysfs_linux_test.go:172
        	Error:      	Max difference between 150 and 148.62817131263358 allowed is 1, but difference was 1.371828687366417
        	Test:       	TestSysfs_PowerAndUtilFromDeltas
FAIL
FAIL	github.com/mostlygeek/llama-swap/internal/perf/monitor	2.241s
FAIL</pre>
