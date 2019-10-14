From: "liff" <liff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] pythonPackages.ansible: add support for hcloud
Date: Mon, 14 Oct 2019 11:00:12 +0000
Message-ID: <71112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71112
X-GitHub-Login: liff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Using Hetzner Cloud [inventory plugin](https://docs.ansible.com/ansible/latest/plugins/inventory/hcloud.html) and [cloud modules](https://docs.ansible.com/ansible/latest/modules/list_of_cloud_modules.html#hcloud) requires the availability of [hcloud-python](https://github.com/hetznercloud/hcloud-python) (also: #69151).

A slight caveat is that due to the way Ansible works, using the cloud module on localhost may need something like this to work:
```
ansible_python_interpreter=`which python`
```
###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Notify maintainers

cc @joamaki @costrouc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/71112
base-commit: c2092f6f385d24d0f4cb0bc3a73131d04c1a54fd
