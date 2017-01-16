From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] [WIP] rust: add update script
Date: Mon, 16 Jan 2017 10:25:23 +0000
Message-ID: <21922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21922
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Policy question: How frequent do we want to update rustNightly?
 
## Things done

- script to automatically provide checksums for stable, beta, nightly (only `depsSha256` needs to be updated manually)
- rust is always build by the same upstream pre-compiled rust version
- unify code for bootstraping + add platforms for all channels
- fix rustc sandbox builds (cargo no longer download the registry)

## TODO
- [  ] integrate update script into general update script infrastructure
- [  ] automate update of `depsSha256`

###### Motivation for this change



###### Things done

- [ ] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/21922
base-commit: 922d0eb1521892823d94e30456e9c1d3415b41ab
