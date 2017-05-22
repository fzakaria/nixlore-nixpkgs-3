From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 000/100] swap: extend randomEncryption to plainOpen and ability to select cipher
Date: Mon, 22 May 2017 18:53:59 +0000
Message-ID: <25999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25999
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Based on https://github.com/NixOS/nixpkgs/pull/25900 I expanded the configuration of swapDevices.*.randomEncryption to a set of options to enable users to choose a cipher etc.

```
randomEncryption = (true|false);
```

becomes
```
randomEncryption = {
  enable = (true|false);
  cipher = "aes-xts-plain64";
  source = "/dev/urandom";
};
```

Of course __this breaks all current user configurations__ when they already use randomEncryption.

###### Things done

- [X] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
   - [X] NixOS
   - [ ] macOS
   - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/25999
base-commit: 157b5bd1f0ce284bc258c5442e98f56ff65829da
