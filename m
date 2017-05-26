From: "matejc" <matejc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] docker tools: fix pull image function
Date: Fri, 26 May 2017 16:40:22 +0000
Message-ID: <26131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26131
X-GitHub-Login: matejc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
- current dockerTools.pullImage outputs 404 no matter what image you gave it even before it starts to download layers (as far as I can see v1 docker registry api is deprecated)
- current dockerTools.pullImage does not support "/" in the imageName

###### Things done

Mentioned issues are resolved.

And yes, I do use qemu for starting docker daemon and downloading the image with it, it is the most reliable option (and it works without kvm enabled system, altho a bit slow) and I know that it is not ideal, but if someone wants to make it better, use something like https://pypi.python.org/pypi/python-dxf and reverse engineer the json file(s) needed

- [x] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/26131
base-commit: 12b6c4d4de17d1b8b37a74319f48c964166a6670
