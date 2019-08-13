From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] varnish5: fix build
Date: Tue, 13 Aug 2019 12:57:23 +0000
Message-ID: <66564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66564
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
fixing some regression from #66559

varnish5 isn't ready for the upgrade to python3, but varnish 6 requires it, so i parameterized it in the generic builder.

###### Things done

- [X] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [X] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [X] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Notify maintainers

cc @fpletz  @mmahut

before:
```
[1 built (1 failed), 21 copied (28.5 MiB), 19.5 MiB DL]
error: build of '/nix/store/zjv7yyzyjbj4f0zf9kzwc9ifj9m42mc0-env.drv' failed
https://github.com/NixOS/nixpkgs/pull/66559
4 package failed to build:
collectd collectd-data prometheus-varnish-exporter varnish
```
after:
```
[1 built, 6 copied (15.8 MiB), 4.0 MiB DL]
5 package were build:
collectd collectd-data prometheus-varnish-exporter varnish varnish4
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/66564
base-commit: 8f5ce70861a5a4a011cc6e8a4af3ca2298790f2e
