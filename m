From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] doc: Fixes documented default option for `<name>` for submodules.
Date: Mon, 14 May 2018 00:42:13 +0000
Message-ID: <40464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40464
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes #40463

This is related to change 1d56d0c8a79334cd7149fd580512046558eaac78

###### Motivation for this change

Example from the man page:
```
       security.acme.certs.<name>.domain
           Domain to fetch certificate for (defaults to the entry name)
           Type: string
           Default: "‹name›"
           Declared by:
               <nixpkgs/nixos/modules/security/acme.nix>

```
Example from the (local) manual:

![20180513204100](https://user-images.githubusercontent.com/132835/39973444-037bbb78-56ee-11e8-9b78-22a1b4e16ae9.png)

###### Things done

- ✔️ Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - ✔️ NixOS
   - ❌ macOS
   - ❌ other Linux distributions
- ❌ Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- ✔️ Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/40464
base-commit: 09204fe806ffac69c889cbd892187e00afaf6e81
