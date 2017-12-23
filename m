From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] liblouis: init at 3.4.0
Date: Sat, 23 Dec 2017 17:19:56 +0000
Message-ID: <33013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33013
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Optional dependency of [orca](https://github.com/NixOS/nixpkgs/pull/32866)

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)

      nix-shell -p liblouis --run "echo 'Quick brown fox' | lou_translate --forward en-us-g2.ctb"

      nix-shell -p liblouis python3 --pure --run "python -c \"import louis; print(louis.translate([b'en-us-g2.ctb'], 'Hello world!', cursorPos=5))\""

- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

cc @berce

---
GitHub: https://github.com/NixOS/nixpkgs/pull/33013
base-commit: b322cad42bc4040b76c7e82490947aef5ac9b734
