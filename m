From: "florianjacob" <florianjacob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] nixos/piwik: Adjust to recent NixOS changes, use nginx's virtualHost instead of replicating
Date: Wed, 30 Aug 2017 14:28:31 +0000
Message-ID: <28749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28749
X-GitHub-Login: florianjacob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Get the piwik module up to date again:

* Make piwik work with changes introduced by #27426 by using the nginx virtualHost module, which greatly improves flexibility of the piwik nginx setup. This leads to showing all nginx vhost options in the piwik part of the options documentation again, which one could see as a downside of this approach. Also, the defaults mentioned in those options do not take into account the defaults set at [this](https://github.com/NixOS/nixpkgs/compare/master...florianjacob:piwik-improve-config?expand=1#diff-f8c1b8b576a6940611cf0574b73b4c0dR169), but I found no way how this could be solved and therefore documented the defaults [in the option description](https://github.com/NixOS/nixpkgs/compare/master...florianjacob:piwik-improve-config?expand=1#diff-f8c1b8b576a6940611cf0574b73b4c0dR74)
* Resolve #27704 by improving documentation and not requiring `webServerUser` if nginx module is used.
* Remove manual part on mail sending issues with piwik as #26611 was resolved and it now works.

###### Things done

- [ ] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
   - [X] NixOS
   - [ ] macOS
   - [ ] Linux
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [X] Tested execution of all binary files (usually in `./result/bin/`)
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/28749
base-commit: ed6bd02a9d1446e5e2af9f599e49ab69a9d72e06
