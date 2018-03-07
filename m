From: "phile314-fh" <phile314-fh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/6] mongodb: Add authentication support
Date: Wed, 07 Mar 2018 14:49:13 +0000
Message-ID: <36421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36421
X-GitHub-Login: phile314-fh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Add support for authentication to the MongoDB NixOS module.

MongoDB makes this a bit difficult, because it has no default admin/root user. So if we would just enable authentication this would make MongoDB completely inaccessible. I chose to instead create a default root db user. Users can then change the root password or create additional users using the normal MongoDB functions. There is a minimal security risk, as during initial setup MongoDB is started without authorization on the local loopback interface. Similarly, there will be a time window between the first startup and the time the initial root password can be changed by the user.

This is the best approach I have come up so far. Better ideas are welcome ;-)

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [x] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/36421
base-commit: 5711eb56926181c70c54a643fd2557512fb42def
