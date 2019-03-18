From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/datadog-agent: change start command
Date: Mon, 18 Mar 2019 19:19:55 +0000
Message-ID: <57871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57871
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Command "start" is deprecated
```
мар 18 22:18:21 mail.elven.pw systemd[1]: Stopping Datadog agent monitor...
мар 18 22:18:21 mail.elven.pw systemd[1]: Stopped Datadog agent monitor.
мар 18 22:18:21 mail.elven.pw systemd[1]: Starting Datadog agent monitor...
мар 18 22:18:21 mail.elven.pw systemd[1]: Started Datadog agent monitor.
мар 18 22:18:21 mail.elven.pw sc5hvpws8sykrl453krxba8y8zvxphln-unit-script-datadog-agent-start[6164]: Command "start" is deprecated, Use "run" instead to start the Agent

```
###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Assured whether relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/57871
base-commit: 0f3146eda73d21a1d3dd6b4a4ed593cab4e1650b
