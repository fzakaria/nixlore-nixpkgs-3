From: "lukeadams" <lukeadams@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] phantomjs2: set QT_QPA_PLATFORM to allow use in daemons
Date: Sat, 20 Jan 2018 05:59:18 +0000
Message-ID: <34069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34069
X-GitHub-Login: lukeadams
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

resolves issues with Grafana alert image attachments

Suggested in https://github.com/ariya/phantomjs/issues/15217#issuecomment-354713760

Grafana logs showed this:
```
Jan 19 22:20:42 elastomer grafana-server[3418]: QStandardPaths: XDG_RUNTIME_DIR not set, defaulting to '/tmp/runtime-grafana'
Jan 19 22:20:42 elastomer grafana-server[3418]: qt.qpa.screen: QXcbConnection: Could not connect to display
Jan 19 22:20:42 elastomer grafana-server[3418]: Could not connect to any X display.
```
###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/34069
base-commit: b81c65ce0a4c671db405890bcefd7f17dcb3eb9c
