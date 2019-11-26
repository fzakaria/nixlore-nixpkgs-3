From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] cryfs: 0.9.10 -> 0.10.2
Date: Tue, 26 Nov 2019 22:03:03 +0000
Message-ID: <74296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74296
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Package update
\+ re-enable tests after #56391

I'm not replacing the bundled `spdlog` because spdlog is just a bunch of headers and there is no closure-size gain to unbundle it. Plus we have to maintain an old spdlog 0.16.x just for cryfs, so after this we would be able to keep just one spdlog in nixpkgs.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Determined the impact on package closure size (by running `nix path-info -S` before and after)
```console
/nix/store/xzw0j3ms9wwqvmdv6ycybwdh113j8pcp-cryfs-0.9.10           3.0M  133.2M
/nix/store/rh5757ybi5a846k8z8l6xqghbzs44img-cryfs-0.10.2           4.0M  162.7M
```
- [x] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Notify maintainers

cc @peterhoeg

---
```console
$ /nix/store/rh5757ybi5a846k8z8l6xqghbzs44img-cryfs-0.10.2/bin/cryfs --show-ciphers
CryFS Version 0.10.2

aes-256-gcm
aes-256-cfb
aes-128-gcm
aes-128-cfb
twofish-256-gcm
twofish-256-cfb
twofish-128-gcm
twofish-128-cfb
serpent-256-gcm
serpent-256-cfb
serpent-128-gcm
serpent-128-cfb
cast-256-gcm
cast-256-cfb
mars-448-gcm
mars-448-cfb
mars-256-gcm
mars-256-cfb
mars-128-gcm
mars-128-cfb
```
I created a new encrypted dir and I could mount, add files, unmount and re-mount without issues.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/74296
base-commit: 87b1c0ef3e534d6bd1cdcb36d855a4cb1410e2cc
