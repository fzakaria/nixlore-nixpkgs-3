From: "plutotulp" <plutotulp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] spamassassin: enable IPv6 support with Socket6
Date: Sun, 15 Dec 2019 14:42:01 +0000
Message-ID: <75694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75694
X-GitHub-Login: plutotulp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Running spamc would fail and spamd would log messages about addresses being too long:

```
  error: Bad arg length for Socket::unpack_sockaddr_in, length is 28,
  should be 16
```

###### Things done
By adding Socket6 as a buildInput, spamd is now able to process emails
without choking on IPv6 addresses.

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [X] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Notify maintainers

cc @peti 
cc @qknight

---
GitHub: https://github.com/NixOS/nixpkgs/pull/75694
base-commit: ad3c49da0e08a9d34e3622f6eaa843368d636ecd
