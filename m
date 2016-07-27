From: "swarren83" <swarren83@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] gocd-agent: 16.5.0-3309 -> 16.6.0-3590
Date: Wed, 27 Jul 2016 17:22:56 +0000
Message-ID: <17311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17311
X-GitHub-Login: swarren83
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Update version to 16.6.0-3590
###### Things done
- [x] Tested using sandboxing
  ([nix.useChroot](http://nixos.org/nixos/manual/options.html#opt-nix.useChroot) on NixOS,
    or option `build-use-chroot` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
  - tested with `nix-build`
- Built on platform(s)
  - [x] NixOS
  - [ ] OS X
  - [ ] Linux
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`

```
[root@nixos:~/nixpkgs]# nix-shell -p nox --run "nox-review wip"
==> We're in a git repo, trying to fetch it
Building in /run/user/0/nox-review-ucu958ej: gocd-agent
these derivations will be built:
  /nix/store/hzfvd8mg4wxhz974pacwrrl91xj3qrjf-go-agent-16.6.0-3590.zip.drv
  /nix/store/5fm8nhkv7380svak0fs4y1a3n8agj24j-gocd-agent-16.6.0-3590.drv
building path(s) ‘/nix/store/d0icfr8n0cbcsydsp8lmmrkxdahg6fvf-go-agent-16.6.0-3590.zip’
/nix/store/j92yglpzzxk2487arlqs76cc81y3gy9j-stdenv/setup: line 494: /run/user/0/nix-build-go-agent-16.6.0-3590.zip.drv-0/env-vars: Permission denied

trying https://download.go.cd/binaries/16.6.0-3590/generic/go-agent-16.6.0-3590.zip
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100 3487k  100 3487k    0     0  1639k      0  0:00:02  0:00:02 --:--:-- 1696k
building path(s) ‘/nix/store/cyig94hh01ljclrnlhwhfh2nwr801rpp-gocd-agent-16.6.0-3590’
/nix/store/j92yglpzzxk2487arlqs76cc81y3gy9j-stdenv/setup: line 494: /run/user/0/nix-build-gocd-agent-16.6.0-3590.drv-0/env-vars: Permission denied
Archive:  /nix/store/d0icfr8n0cbcsydsp8lmmrkxdahg6fvf-go-agent-16.6.0-3590.zip
   creating: /nix/store/cyig94hh01ljclrnlhwhfh2nwr801rpp-gocd-agent-16.6.0-3590/go-agent-16.6.0/
  inflating: /nix/store/cyig94hh01ljclrnlhwhfh2nwr801rpp-gocd-agent-16.6.0-3590/go-agent-16.6.0/LICENSE
  inflating: /nix/store/cyig94hh01ljclrnlhwhfh2nwr801rpp-gocd-agent-16.6.0-3590/go-agent-16.6.0/README.md
  inflating: /nix/store/cyig94hh01ljclrnlhwhfh2nwr801rpp-gocd-agent-16.6.0-3590/go-agent-16.6.0/agent-bootstrapper.jar
  inflating: /nix/store/cyig94hh01ljclrnlhwhfh2nwr801rpp-gocd-agent-16.6.0-3590/go-agent-16.6.0/agent.cmd
  inflating: /nix/store/cyig94hh01ljclrnlhwhfh2nwr801rpp-gocd-agent-16.6.0-3590/go-agent-16.6.0/agent.sh
   creating: /nix/store/cyig94hh01ljclrnlhwhfh2nwr801rpp-gocd-agent-16.6.0-3590/go-agent-16.6.0/config/
  inflating: /nix/store/cyig94hh01ljclrnlhwhfh2nwr801rpp-gocd-agent-16.6.0-3590/go-agent-16.6.0/config/log4j.properties
  inflating: /nix/store/cyig94hh01ljclrnlhwhfh2nwr801rpp-gocd-agent-16.6.0-3590/go-agent-16.6.0/default.cruise-agent
  inflating: /nix/store/cyig94hh01ljclrnlhwhfh2nwr801rpp-gocd-agent-16.6.0-3590/go-agent-16.6.0/init.cruise-agent
  inflating: /nix/store/cyig94hh01ljclrnlhwhfh2nwr801rpp-gocd-agent-16.6.0-3590/go-agent-16.6.0/start-agent.bat
  inflating: /nix/store/cyig94hh01ljclrnlhwhfh2nwr801rpp-gocd-agent-16.6.0-3590/go-agent-16.6.0/stop-agent.bat
  inflating: /nix/store/cyig94hh01ljclrnlhwhfh2nwr801rpp-gocd-agent-16.6.0-3590/go-agent-16.6.0/stop-agent.sh
/nix/store/cyig94hh01ljclrnlhwhfh2nwr801rpp-gocd-agent-16.6.0-3590
Result in /run/user/0/nox-review-ucu958ej
total 0
lrwxrwxrwx 1 root root 66 Jul 27 17:20 result -> /nix/store/cyig94hh01ljclrnlhwhfh2nwr801rpp-gocd-agent-16.6.0-3590
```
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

Update gocd-agent package version to 16.6.0-3590 including new sha.  Modify heapSize
and maxMemory mkOption to accurately reflect their intended purpose of configuring
initial java heap sizes.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/17311
base-commit: cd1dadf860836a1594f4bd5dd1ce5d86026e7d12
