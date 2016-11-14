From: "mikefaille" <mikefaille@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] vagrant: 1.8.6 -> 1.8.7
Date: Mon, 14 Nov 2016 05:22:20 +0000
Message-ID: <20401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20401
X-GitHub-Login: mikefaille
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

In master,  we have Vagrant 1.8.6. Then Virtualbox private interface + nat interface in Vagrantfile make ssh hang if docker is installed.

Refer to : https://github.com/mitchellh/vagrant/issues/7844 

###### Things done

- [x ] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
   - [x ] NixOS
   - [ ] macOS
   - [ ] Linux
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---


I upgrade vagrant mainly for this bug :
https://github.com/mitchellh/vagrant/issues/7844

---
GitHub: https://github.com/NixOS/nixpkgs/pull/20401
base-commit: 8ef3eaeb4e531929ec29a880cb4c67f790e5eb70
