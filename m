From: "nocoolnametom" <nocoolnametom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] znc service: refactor config generation
Date: Wed, 17 May 2017 23:53:18 +0000
Message-ID: <25877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25877
X-GitHub-Login: nocoolnametom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

The current config generation system does not allow for the option of an IRC server password with the network information (see #25876).  Also the Bitlbee control channel, &bitlbee, cannot be set because it doesn't start with a hash (see #25874); rather than change how channels must be defined in configuration by removing the auto-prefixed hash (and thus force everyone who has existing ZNC configuration to need to refactor their config values) I instead allowed the insertion of the specific Bitlbee control channel based upon a boolean value.  I'm not certain if this is the best approach for this channel and welcome better solutions.

Tested all values and their absence and checked the created configuration file to ensure it was built correctly with the proper syntax.

###### Things done

- [X] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
   - [X] NixOS
   - [ ] macOS
   - [ ] Linux
- [X] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/25877
base-commit: afec912d81e08339868e0e1e84234e6ed7f6b3fd
