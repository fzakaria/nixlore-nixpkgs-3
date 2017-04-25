From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] azure-image: switch to use the common make-disk-image.nix
Date: Tue, 25 Apr 2017 03:03:42 +0000
Message-ID: <25197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25197
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

More consistency. See #25165 and #25166 for more context.

Two things:

1. I'd appreciate someone who uses Azure to give this a quick try. @rbvermaa @Phreedom @colemickens perhaps?
2. There's some pretty arcane logic around size computation right now that doesn't make much sense to me, but isn't commented. I took it out, but I imagine I'll probably have to add it back. I tried perusing the Azure docs but couldn't find anything particularly unusual there. If one of you could elaborate on why it's there, it would help me understand and carry over to the common system.

cc @domenkozar 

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
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/25197
base-commit: 3ab98d0971e68ec115c6ffaa259e0e72aedbc80a
