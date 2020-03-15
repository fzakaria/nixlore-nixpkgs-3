From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] [19.09] nextcloud: 16.0.8 -> 16.0.9
Date: Sun, 15 Mar 2020 23:35:46 +0000
Message-ID: <82697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82697
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
https://nextcloud.com/security/advisory/?id=nC-SA-2020-015

~~I'm not sure if Nextcloud 16.0.9 already fixes this~~. Their advisory says it should be fixed by 16.0.10, but the advisory is dated from 2020-02-07, and 16.0.9 was released at 2020-03-13.

I also opened https://github.com/nextcloud/server/issues/19976 upstream for clarification, ~~we should probably still update to this version no matter if it fixes the issue or not.~~

TLDR: This was indeed a typo upstream. Adressed in https://github.com/nextcloud/security-advisories/pull/21

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/82697
base-commit: 107ffbb22ad7920cb3c694dcc1d032a39e003b14
