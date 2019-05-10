From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] iproute: 5.0.0 -> 5.1.0
Date: Fri, 10 May 2019 21:20:12 +0000
Message-ID: <61252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61252
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

~~Please do not merge just yet (or not without testing to be more precise), I will perform some more extensive testing tomorrow.~~

I also added myself as primary maintainer because AFAIK Eelco and Franz are already busy enough with other things and I have some time available (also for issues, etc.) and already committed 2 of the 3 last updates.

The second commit should probably be a separate commit:
~~The second commit is optional and I'd be interested if there are any objections. The reason for the rename is that the package is actually called `iproute2` and not `iproute`:~~
- ~~https://en.wikipedia.org/wiki/Iproute2~~
- ~~https://packages.debian.org/search?searchon=names&keywords=iproute (iproute is only a phased-out transitional dummy package)~~
- ~~https://repology.org/projects/?search=iproute~~
- ~~https://www.spinics.net/lists/netdev/msg569915.html (actually the subject uses iproute2 while the body starts with iproute :o)~~
###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [x] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Assured whether relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/61252
base-commit: ab18644e3df2ec28d3b715eb2c541f600275df71
