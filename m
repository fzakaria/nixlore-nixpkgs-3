From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: overrideDerivation returns a derivation without .override capability
Date: Tue, 09 Sep 2014 20:54:13 +0000
Message-ID: <4017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4017
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Today I wanted to use packageOverrides to supply a patched qemu for all of nixpkgs. I tried this:

```
  qemu = pkgs.lib.overrideDerivation pkgs.qemu (attrs: {
    patches = attrs.patches ++ [ ./qemu-increase-max-serial-ports.patch ];
  });
```

But it blew up because all-packages.nix has this line `qemu_kvm = lowPrio (qemu.override { x86Only = true; });`, and the result of overrideDerivation lacks `.override`. The result being

```
$ nixos-rebuild build
building Nix...
building the system configuration...
error: attribute `override' missing, at /home/bfo/nixpkgs/pkgs/top-level/all-packages.nix:7775:23
(use `--show-trace' to show detailed location information)
```

With the help of @lethalman on IRC, I managed to use makeOverridable to make it happen (or rather, he managed!):

```
    qemu = pkgs.lib.makeOverridable (args: pkgs.lib.overrideDerivation (pkgs.qemu.override args) (attrs: {
      patches = attrs.patches ++ [ ./qemu-increase-max-serial-ports.patch ];
    })) { };
```

But IMHO, overrideDerivation should be able to do this by itself.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/4017
