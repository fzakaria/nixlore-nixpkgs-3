From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] stop using hardeningDisable = [ "fortify" ]; for Go packages
Date: Sun, 27 Oct 2019 13:59:16 +0000
Message-ID: <72093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72093
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

it seems that the issue #25959 is not present anymore. Let's get rid of the workarounds.

The following got built just fine:
```
$ nix-shell -I nixpkgs=. -p go-ethereum containerd docker podman livepeer trezord flannel
```
###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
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

go-ethereum: @adisbladis @asymmetric @lionello @xrelkd
containerd: @offline @vdemeester
docker: @nequissimus @offline @tailhook @vdemeester @periklis
podman: @vdemeester @saschagrunert
livepeer: @elitak
flannel: @johanot @offline

---
GitHub: https://github.com/NixOS/nixpkgs/pull/72093
base-commit: aa06cb3782de8ca81b00721a610bf181d50fdae8
