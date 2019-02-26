From: "pukkamustard" <pukkamustard@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] nixos/guix: init at 1.0.0
Date: Tue, 26 Feb 2019 20:27:17 +0000
Message-ID: <56430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56430
X-GitHub-Login: pukkamustard
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add [GNU Guix package manager](https://www.gnu.org/software/guix/) as a NixOS module that can be enabled with the configuration `services.guix.enable = true`.

- Guix was previously available in nixpkgs (https://github.com/NixOS/nixpkgs/commit/b9960211abaaaac044d9bfa0a8395fde46847d05) but was removed (https://github.com/NixOS/nixpkgs/commit/5dab370d7779b0e372da00dcd262c64c2d8b58eb) as the package was not maintained or used.
- A more recent pull request to include Guix (only as package - without daemon, etc.): https://github.com/NixOS/nixpkgs/pull/43221
- Uses the Guix binary tarball and installation as described [here](https://www.gnu.org/software/guix/manual/en/html_node/Binary-Installation.html#Binary-Installation).
- Based on previous work: https://euandre.org/2018/07/17/running-guix-on-nixos.html

## Todo

I would like to ask for input and assistance in how to tackle these issues.

- [x] Activation script causes a warning that should be prevented.
```
guile: warning: failed to install locale
hint: Consider installing the `glibc-utf8-locales' or `glibc-locales' package and defining `GUIX_LOCPATH', along these lines:

     guix package -i glibc-utf8-locales
     export GUIX_LOCPATH="$HOME/.guix-profile/lib/locale"

See the "Application Setup" section in the manual, for more info.
```
Hint on how to prevent the warning is already given. But how to do this nicely

- [ ] Currently some setup is done using `environment.shellInit`. I have mixed feelings about messing with users `PATH`. This could be forgone and users could be required to do manual setup of their environment to use Guix (see [Application Setup](https://www.gnu.org/software/guix/manual/en/html_node/Application-Setup.html#Application-Setup)).

- [x] Related to point above: Directory in Guix profile containing info files needs to be added to `INFOPATH` environment variable. This is currently attempted in `environment.shellInit` but does not seem to work.

- [ ] Support more platforms than just `x86_64`.

## Futher Improvements

### Bootstrap Guix

Instead of using the Guix binary tarball it would be much cooler to [bootstrap Guix](https://www.gnu.org/software/guix/manual/en/html_node/Bootstrapping.html#Bootstrapping) from a smaller bootstrap binaries.

### Automated test

A NixOS test that checks functioning of Guix.

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Assured whether relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/56430
base-commit: 0d00b0b646b7a3c909631354adc16ae07be44bc8
