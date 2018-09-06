From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] shorewall: init at 5.2.3.3
Date: Thu, 06 Sep 2018 03:27:18 +0000
Message-ID: <46131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46131
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
The [Shoreline Firewall](http://shorewall.org/Introduction.html) is a great firewall based upon Linux's Netfilter: "Shorewall is not the easiest to use of the available iptables configuration tools but I believe that it is the most flexible and powerful."

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [x] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
       NOTE: only tested manually with a very basic setup.
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).
       FIXME: maintainers field not set so far.

---

# FIXME
A lot of `collision between` happen between the `share/shorewall` from the `shorewall` package and the `share/shorewall` from the `shorewall6` package.
```
collision between `/nix/store/hb223l2y13cqcrjp7a45xgs262j86ssb-shorewall-5.2.0.5/share/shorewall/macro.SVN' and `/nix/store/ihcd7r0wr3b4vk0n8cccn37d8l58cw21-shorewall6-5.2.0.5/share/shorewall/macro.SVN'
collision between `/nix/store/hb223l2y13cqcrjp7a45xgs262j86ssb-shorewall-5.2.0.5/share/shorewall/macro.Edonkey' and `/nix/store/ihcd7r0wr3b4vk0n8cccn37d8l58cw21-shorewall6-5.2.0.5/share/shorewall/macro.Edonkey' 
collision between `/nix/store/hb223l2y13cqcrjp7a45xgs262j86ssb-shorewall-5.2.0.5/share/shorewall/action.DNSAmp' and `/nix/store/ihcd7r0wr3b4vk0n8cccn37d8l58cw21-shorewall6-5.2.0.5/share/shorewall/action.DNSAmp'
collision between `/nix/store/hb223l2y13cqcrjp7a45xgs262j86ssb-shorewall-5.2.0.5/share/shorewall/action.A_REJECT' and `/nix/store/ihcd7r0wr3b4vk0n8cccn37d8l58cw21-shorewall6-5.2.0.5/share/shorewall/action.A_REJECT'
collision between `/nix/store/hb223l2y13cqcrjp7a45xgs262j86ssb-shorewall-5.2.0.5/share/shorewall/macro.Git' and `/nix/store/ihcd7r0wr3b4vk0n8cccn37d8l58cw21-shorewall6-5.2.0.5/share/shorewall/macro.Git'
.
.
.
```
No idea if this is that bad, nor how to fix this. Maybe there is a cleaner way to let `shorewall` reuse `shorewall-core`, and likewise to let `shorewall6` reuse both of them. Currently the `installPhase`s do `cp -r -s ${shorewall-core} $out` or `cp -r -s ${shorewall}/share/shorewall $out/share/`.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/46131
base-commit: 97da2d22fed6b55d331c565a5817e97d74063397
