From: "khumba" <khumba@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] patch-shebangs.sh: fix error messages to go to stderr, not '0' file
Date: Sat, 21 Mar 2020 01:40:10 +0000
Message-ID: <83046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83046
X-GitHub-Login: khumba
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

`patch-shebangs.sh` displays error messages when it's called without arguments, and when it can't handle a shebang line it finds.  However, these error messages are being written to a `0` file rather than stdout or stderr, so these error messages never appear in build logs, and a build will simply fail with for example:

    ...
    patching script interpreter paths in /nix/store/...-shebangs-error-test
    builder for '/nix/store/...-shebangs-error-test.drv' failed with exit code 1
    error: build of '/nix/store/...-shebangs-error-test.drv' failed

without showing the cause of the failure.  This change sends the error messages to stderr instead.

I've tested this change by building the `shebangs-error-test.nix` on before and after the change applied to staging, and ensured that the error message appeared with the change applied.  This looks like it will force lots of rebuilds, since some `bootstrap-stage0` and `bootstrap-stage1` rebuilds were triggered just for this test build.  I'm also attempting to build the NixOS boot.nix test, but because of the rebuilds, this might take a while.

...Unless a `0` file has some significance somewhere and I'm simply not aware of it!

shebangs-error-test.nix:

    with import ./. {};
    let
      script = writeScript "foo" ''
        #!/usr/bin/env -S python3 -u
        print("Hello, world!")
      '';
    in
    stdenv.mkDerivation {
      name = "shebangs-error-test";
      unpackPhase = "true";
      installPhase = ''
        mkdir -p $out/bin
        cp ${script} $out/bin/foo
      '';
    }

###### Things done

- [X] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [X] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/83046
base-commit: 8c514e9e7ba9883a48a91e0db08f08d44ca46036
