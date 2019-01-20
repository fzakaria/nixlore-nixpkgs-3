From: "periklis" <periklis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: coredns: How to handle manual deps in parallel to vendored deps
Date: Sun, 20 Jan 2019 11:34:23 +0000
Message-ID: <54369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/54369
X-GitHub-Login: periklis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
I am trying to update `coredns` to `v1.3.1` which is currently outdated in our repository. Although the package switched to vendored dependencies, some of them ae still installed manually with a extra make target `make godeps`:
```
.PHONY: godeps
godeps:
        @ # Not vendoring these, so external plugins compile, avoiding:
        @ # cannot use c (type *"github.com/mholt/caddy".Controller) as type
        @ # *"github.com/coredns/coredns/vendor/github.com/mholt/caddy".Controller like errors.
        (cd $(GOPATH)/src/github.com/mholt/caddy 2>/dev/null              && git checkout -q master 2>/dev/null || true)
        (cd $(GOPATH)/src/github.com/miekg/dns 2>/dev/null                && git checkout -q master 2>/dev/null || true)
        (cd $(GOPATH)/src/github.com/prometheus/client_golang 2>/dev/null && git checkout -q master 2>/dev/null || true)
        go get -u github.com/mholt/caddy
        go get -u github.com/miekg/dns
        go get -u github.com/prometheus/client_golang/prometheus/promhttp
        go get -u github.com/prometheus/client_golang/prometheus
        (cd $(GOPATH)/src/github.com/mholt/caddy              && git checkout -q v0.11.1)
        (cd $(GOPATH)/src/github.com/miekg/dns                && git checkout -q v1.1.3)
        (cd $(GOPATH)/src/github.com/prometheus/client_golang && git checkout -q v0.9.1)
```

My question is how to handle this corner case, since go2nix doesn't manage them?

cc @Mic92

---
GitHub: https://github.com/NixOS/nixpkgs/issues/54369
