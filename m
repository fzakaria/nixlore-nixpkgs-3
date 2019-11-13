From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prometheus: 2.13.1 -> 2.14.0
Date: Wed, 13 Nov 2019 13:57:23 +0000
Message-ID: <73339.c553415006@nixpkgs.nixlore.dev>
In-Reply-To: <73339@nixpkgs.nixlore.dev>
References: <73339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73339#issuecomment-553415006
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The tests are failing for me. An extra dependency is apparently needed.

```
running tests
compilation error :go: contrib.go.opencensus.io/exporter/ocagent@v0.6.0: Get https://proxy.golang.org/contrib.go.opencensus.io/exporter/ocagent/@v/v0.6.0.mod: dial tcp: lookup proxy.golang.org on [::1]:53: read udp [::1]:56691->[::1]:53: read: connection refused

FAIL    github.com/prometheus/prometheus/cmd/prometheus 0.096s
FAIL
builder for '/nix/store/f6lmxbn3fmjflh4x43dzlzj7m7r27fbk-prometheus-2.14.0.drv' failed with exit code 1
error: build of '/nix/store/f6lmxbn3fmjflh4x43dzlzj7m7r27fbk-prometheus-2.14.0.drv' failed
```

Why do they want to send data to opencensus.io anyway? :scream:
