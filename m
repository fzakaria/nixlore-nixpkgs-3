From: "johanot" <johanot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/dockerPreloader: guard the entire implemetation with mkIf on image list
Date: Mon, 11 Feb 2019 22:45:02 +0000
Message-ID: <55589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55589
X-GitHub-Login: johanot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
I've been seeing issues where existing preloaded images in the docker daemon gets garbled when restarting `docker.service`. This happens because dockerPreloader overwrites `repository.json` and it is not designed to preserve any images that might be pre-loaded before it runs.

*example:*
![image](https://user-images.githubusercontent.com/998763/52598569-6d759b80-2e56-11e9-83d2-eae00073b2ad.png)

Currently, there's no way of disabling the dockerPreloader. But I think it is ok to assume that if the list of images to preload is empty, we can safely drop configuring the systemd unit for the preloader. What do you say @nlewo?

cc @srhb

###### Things done

- [X] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [X] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [X] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Assured whether relevant documentation is up to date
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).
---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/55589
base-commit: a27de564b93ff7c09d99fc44297721d7b0409d63
