From: "tilpner" <tilpner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/knot-resolver: extraFeatures depends on listenDoH, awkward to workaround
Date: Wed, 26 Feb 2020 11:30:56 +0000
Message-ID: <81109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/81109
X-GitHub-Login: tilpner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

My kresd configuration invokes features that depend on cqueues, which is disabled by default
and can be enabled with `.override { extraFeatures = true; }`.

Since the kresd modules does not have a package option, the user can overlay this new package
and the module will use it. Until 20.03, where the module itself overrides the package again,
undoing my previous override if `listenDoH == []`.

https://github.com/NixOS/nixpkgs/blob/68df00b0ba61eb304549dd52154622fdcc4c806e/nixos/modules/services/networking/kresd.nix#L35-L37

This can be worked around with

```
  nixpkgs.overlays = [
    (self: super: rec {
      # this adds lua cqueues, required for watching the rpz file
      # prohibit further overrides, because the kresd module undoes this override
      knot-resolver = (super.knot-resolver.override {
        extraFeatures = true;
      }) // { override = _: knot-resolver; };
    })
  ];
```

but that's hacky, and there should be a better way.

**Expected behavior**

Either of these would be better, but I opened an issue instead of a PR, to discuss alternate solutions
- Add an option to enable features
- Add a package option
- Conditionally override if `listenDoH != []`, but don't override if it's empty

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: knot-resolver
# a list of nixos modules affected by the problem
module: services.kresd
```

cc @vcunat

---
GitHub: https://github.com/NixOS/nixpkgs/issues/81109
