From: "jonmeredith" <jonmeredith@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Add yubioath-desktop application and required pyscard module
Date: Thu, 19 Jan 2017 03:22:57 +0000
Message-ID: <21983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21983
X-GitHub-Login: jonmeredith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Adds support for the YubiKey OTP desktop app. Yubikeys are hardware authentication tokens you can use for 2FA.  There's already some support in Nix.

The derivation should build without a Yubikey, you just won't be able to use it.

With YubiKey inserted.
```
jon@jdmt460s> ./result/bin/yubioath                             ~/nixos/nixpkgs
GitHub:ronmeredith      xxxxxx
```

And without

```
jon@jdmt460s> ./result/bin/yubioath                             ~/nixos/nixpkgs
Usage: yubioath show [OPTIONS] [QUERY]...

Error: No YubiKey found!
```

(apologies for the first pull request on this - it came from the wrong account so I close it)

###### Things done

- [x] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/21983
base-commit: 0baa434f2c13059b8845a30189a60d852a9c71e6
