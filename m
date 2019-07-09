From: "rw" <rw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] [darwin] Fix fetchzip call by using https not http
Date: Tue, 09 Jul 2019 21:26:26 +0000
Message-ID: <64546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64546
X-GitHub-Login: rw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
The installation of `adv_cmds` on OSX 10.14.4 failed because the hardcoded URL failed to work with fetchzip/fetchurl. This may be due to changes in how AWS hosts S3 files over HTTP/HTTPS.

This PR updates the hardcoded URL scheme from HTTP to HTTPS. On this OSX machine, the build passes as a result.

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [ ] NixOS
   - [X] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/64546
base-commit: 3fe8d63170b63ae37ef018d2c4844cfb8bbde2b9
