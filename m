From: "willghatch" <willghatch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] bind: Expand description of services.bind.cacheNetworks
Date: Wed, 23 Oct 2019 16:11:47 +0000
Message-ID: <71828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71828
X-GitHub-Login: willghatch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The new description should give more clear understanding of when to
edit the option.

###### Motivation for this change

I used NixOS to set up a DNS server that is authoritative for certain zones.  The description of the `cacheNetworks` option made me think I needed to set it to `"any"` to allow people to query the zone I set up.  Reading the source of the module would have clarified my understanding, but at the time I just read the description and thought little of it.  Later I discovered I was getting tons of DNS requests and presumably being used for a DNS amplification attack or similar.  I have fixed the problem now, but I would like the option to have a clearer description so others don't make the same mistake I did.

I'm not tied to the prose I wrote, but I would like to see the description expanded to clarify the issue.

###### Things done

I only changed a string.  I only tested it as far as ensuring that it didn't cause a syntax error.

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Notify maintainers

cc @peti @globin

---
GitHub: https://github.com/NixOS/nixpkgs/pull/71828
base-commit: 5d30102c6a20356194ec96ee893e101e57aee517
