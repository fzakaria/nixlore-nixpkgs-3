From: "alinnow" <alinnow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] python3Packages.trezor_agent: fix startup error
Date: Thu, 17 Oct 2019 15:24:34 +0000
Message-ID: <71290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71290
X-GitHub-Login: alinnow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

`python3Packages.trezor_agent` fails on startup on 19.09 with
```
Traceback (most recent call last):
  File "/nix/store/nd21l71zzy2833bbab1rmikmwg29602p-python3.7-trezor_agent-0.10.0/bin/.trezor-agent-wrapped", line 7, in <module>
    from trezor_agent import ssh_agent
  File "/nix/store/nd21l71zzy2833bbab1rmikmwg29602p-python3.7-trezor_agent-0.10.0/bin/trezor_agent.py", line 1, in <module>
    import libagent.gpg
  File "/nix/store/hlzgj54s9pvn702qd4mzgv7h19yi3xh7-python3-3.7.4-env/lib/python3.7/site-packages/libagent/gpg/__init__.py", line 21, in <module>
    import pkg_resources
ModuleNotFoundError: No module named 'pkg_resources'
```
###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [X] NixOS
   - [x] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [X] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Notify maintainers

cc @np @mmahut

---
GitHub: https://github.com/NixOS/nixpkgs/pull/71290
base-commit: a45785a7b39895c51e69ef39eb9ae8c997ac282f
