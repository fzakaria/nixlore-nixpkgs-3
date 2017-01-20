From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/7] DNS related changes
Date: Fri, 20 Jan 2017 09:01:20 +0000
Message-ID: <21999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21999
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
I decided to migrate my homeserver to NixOS and found a few things still missing from nixpkgs.
This PR mainly focuses on the DNS stack, changes are:

 1.  DNSChain: fixed the broken node package and improved the service
 2. PDNS Recursor: added a package and a nixos module
 3. Namecoind: modified the server so that it can run even with the default config
 4. DNScrypt: added a nixos module for the wrapper server and updated the proxy package

###### Things done

- [x] Tested using sandboxing (I tested individually each commits in a VM and the whole changes in a real machine)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

I think it should be possible to pull these commits separately if you think it's too much for a single PR.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/21999
base-commit: 13d6681ce72ac265f03013247f60ab3d001779e0
