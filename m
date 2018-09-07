From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] lib: Improve overrideExisting implementation
Date: Fri, 07 Sep 2018 19:55:06 +0000
Message-ID: <46336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46336
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
The original implementation was overcomplicated

@Profpatsch

Because it was fun I did the proof for this, even though it's pretty easy to see why it works:

#### Proof of equivalence

The definition of `or` can be thought of as:
```
a.n or e == if a ? n then a.n else e
```
First we prove that `attrByPath [attr] old.${attr} new` == `new.${attr} or old.${attr}`
```nix

attrByPath [attr] old.${attr} new
# Def. attrByPath
let attr' = head [attr]; in
if new ? ${attr'} then attrByPath (tail [attr]) old.${attr} new.${attr'} else old.${attr}
# Def. head, tail
let attr' = attr; in
if new ? ${attr'} then attrByPath [] old.${attr} new.${attr'} else old.${attr}
# Substitution
if new ? ${attr} then attrByPath [] old.${attr} new.${attr} else old.${attr}
# Def. attrByPath
if new ? ${attr} then new.${attr} else old.${attr}
# Def. or
new.${attr} or old.${attr}
```
```nix
old // listToAttrs (map (attr: nameValuePair attr (attrByPath [attr] old.${attr} new)) (attrNames old))
# Via above proof
old // listToAttrs (map (attr: nameValuePair attr (new.${attr} or old.${attr})) (attrNames old))
# Def. nameValuePair
old // listToAttrs (map (attr: { name = attr; value = new.${attr} or old.${attr}; }) (attrNames old))
# Def. mapAttrs
old // mapAttrs (attr: value: new.${attr} or value) old
# By handwaving, it's much more work to prove that, but it's pretty obvious
mapAttrs (attr: value: new.${attr} or value) old
# Renaming
mapAttrs (name: value: new.${name} or value) old
```
###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/46336
base-commit: 89ef631ab9c8340eef83219fd41a5419d3268849
