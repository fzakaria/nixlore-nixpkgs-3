From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_0/1]_nixos/zabbixServer:_move_pid_file_from_default_(/tm?= =?utf-8?q?p)_to_/run/zabbix_=E2=80=A6?=
Date: Mon, 23 Sep 2019 13:44:15 +0000
Message-ID: <69297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69297
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

…to avoid issues with PrivateTmp=true

###### Motivation for this change
```
sudo -u zabbix /nix/store/c2byq8pqcka13mgzj38cnapvsl8f0byh-zabbix-server-4.2.3/sbin/zabbix_server -R log_level_increase="http poller"
zabbix_server [110889]: cannot open PID file [/tmp/zabbix_server.pid]: [2] No such file or directory
```
Due to usage of `PrivateTmp=true` in the `systemd` service `zabbix` behavior cannot be modified at runtime.
###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Notify maintainers

cc @

---
GitHub: https://github.com/NixOS/nixpkgs/pull/69297
base-commit: 38bb1c373fbe11f75e9cad929bce6cdfc0ddbee4
