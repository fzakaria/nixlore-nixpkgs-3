From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nukeReferences: fix for store paths with special characters
Date: Fri, 03 May 2019 17:12:58 +0000
Message-ID: <60877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60877
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

I'm running nix with store directory in a custom path containing a '+' character. This prevents nukeReferences from working properly because some characters in the path get interpreted as a regular expression special characters. Broken nukeReferences will prevent `python3` from building on my setup because it requires `disallowedReferences = [ openssl.dev ];`.

The proposed fix implements escaping of the special characters in the store path.

###### Things done

Tested with
```nix
with import <nixpkgs> {};

stdenvNoCC.mkDerivation {
  name = "nuke-refs-test";

  nativeBuildInputs = [ nukeReferences ];

  buildCommand = ''
    cat > $out <<EOF
    out: $out
    openssl: ${openssl}
    python: ${python}
    EOF
    nuke-refs -e ${openssl} $out
    echo
    echo "> Only out and python should be nuked:"
    cat "$out"

    echo
    echo "> This should fail:"
    nuke-refs -e /not/a/path $out
  '';
}
```
- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [ ] NixOS
   - [x] macOS
   - [x] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Assured whether relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/60877
base-commit: 56b560942c7b567b1e3d6c48cce0e5891f4e72e6
