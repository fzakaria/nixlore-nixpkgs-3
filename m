From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] netdata: fix load go.d.plugin
Date: Thu, 19 Mar 2020 16:16:14 +0000
Message-ID: <82947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82947
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Fixed load god plugin
```
2020-03-19 17:37:24: netdata INFO  : PLUGINSD[go.d] : connected to '/nix/store/ai9y6r76157n4jv08y7k7s6by3xayzqa-netdata-1.20.0/libexec/netdata/plugins.d/go.d.plugin' running on pid 803
2020-03-19 17:37:24: netdata INFO  : PLUGINSD[charts.d] : connected to '/nix/store/ai9y6r76157n4jv08y7k7s6by3xayzqa-netdata-1.20.0/libexec/netdata/plugins.d/charts.d.plugin' running on pid 804
sh: /nix/store/ai9y6r76157n4jv08y7k7s6by3xayzqa-netdata-1.20.0/libexec/netdata/plugins.d/go.d.plugin: No such file or directory
2020-03-19 17:37:24: netdata ERROR : PLUGINSD[go.d] : read failed: end of file
2020-03-19 17:37:24: netdata ERROR : PLUGINSD[go.d] : '/nix/store/ai9y6r76157n4jv08y7k7s6by3xayzqa-netdata-1.20.0/libexec/netdata/plugins.d/go.d.plugin' (pid 803) disconnected after 0 successful data collections (ENDs).
2020-03-19 17:37:24: netdata ERROR : PLUGINSD[go.d] : child pid 803 exited with code 127.
2020-03-19 17:37:24: netdata ERROR : PLUGINSD[go.d] : '/nix/store/ai9y6r76157n4jv08y7k7s6by3xayzqa-netdata-1.20.0/libexec/netdata/plugins.d/go.d.plugin' (pid 803) exited with error code 127 and haven't collected any data. Disabling it.
2020-03-19 17:37:24: netdata INFO  : PLUGINSD[go.d] : thread with task id 786 finished
```
cc @Mic92

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/82947
base-commit: 4726a8f2d4d6db0565c634551e59d4510af8ef6e
