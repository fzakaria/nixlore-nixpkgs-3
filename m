From: "offlinehacker" <offlinehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] dockerTools: allow to pass extraCommands, uid and gid to buildLayered image
Date: Tue, 25 Dec 2018 22:12:30 +0000
Message-ID: <52870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52870
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I want to create additional files during build, and change permissions. This is an example:
```nix
pkgs.dockerTools.buildLayeredImage {
  name = "xtruder/kubepatcher";
  tag = "latest";

  contents = [ pkg pkgs.cacert passwd group ];

  extraCommands = ''
    mkdir tmp
    chmod 1777 tmp
  '';

  config = {
    Entrypoint = "${pkg}/bin/kubepatcher";
    Cmd = [ "--logtostderr" ];
    User = "app";
  };
}
```
###### Motivation for this change

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [x] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Assured whether relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/52870
base-commit: 2f1e8d40cf4da766649ddd1f3fe206ec8c678bb1
