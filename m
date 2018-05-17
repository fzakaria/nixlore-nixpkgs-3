From: "seppeljordan" <seppeljordan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_0/1]_nixos/kubernetes:_Update_kube-dns_and_kube-dashbash?= =?utf-8?q?board_docker_image=E2=80=A6?=
Date: Thu, 17 May 2018 12:11:19 +0000
Message-ID: <40665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40665
X-GitHub-Login: seppeljordan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

… derivations to new pullImage function signature

###### Motivation for this change
Hi,
I tried to run kubernetes on my nixos/unstable system.  Unfortunately nix refused to build kube-dns and kube-dashboard.  It looks like this is caused by a change in the function signature of `pkgs/build-tools/docker/default.nix:pullImage`.  This patch tries to fix that.

~~I tested the module on my local system, but unfortunately the nixos tests for kubernetes are not "working" for other reasons I do not understand quite right.  However, the build failure does not occur anymore with this patch and the problems arise for me at runtime and seem -- as far as I understand -- not related to the thing this patch tries fix.~~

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
GitHub: https://github.com/NixOS/nixpkgs/pull/40665
base-commit: 1d424ba1699a0b955a974ec316f770004eb0f004
