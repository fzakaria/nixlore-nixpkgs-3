From: "richardlarocque" <richardlarocque@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] mosquitto: Explicitly configure password file
Date: Wed, 05 Jul 2017 01:27:51 +0000
Message-ID: <27131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27131
X-GitHub-Login: richardlarocque
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds explicit entry to mosquitto configuration file to specify the path
of the password file.

This path matches the path of the automatically-generated password file
defined elsewhere in this service definition, so there is no need to
make it configurable.

###### Motivation for this change

See further details at https://github.com/NixOS/nixpkgs/issues/27130.

###### Things done

- [ ] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] Linux
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/27131
base-commit: 638b67146dc74b0fe606a49b9daebc921207e675
