From: "fboussarsar" <fboussarsar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] dd-agent: Excluding tracefs from disk checks
Date: Mon, 05 Mar 2018 11:37:44 +0000
Message-ID: <36335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36335
X-GitHub-Login: fboussarsar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The agent generates a lot of warning logs due to permission issues on tracefs

###### Motivation for this change
Datadog complains about permissions to access tracefs every run:

dd-agent:2018-02-14 11:00:40,697 | WARNING | dd.collector | checks.disk(disk.py:106) | Unable to get disk metrics for /sys/kernel/debug/tracing: [Errno 13] Permission denied: '/sys/kernel/debug/tracing'
Being unable to imagine a scenario where this FS needs monitoring, I assume it's wise to exclude it.

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/36335
base-commit: 97693915e1d31478528ee72e8d1fea5aa384577b
