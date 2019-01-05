From: "taku0" <taku0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] thunderbird: 60.3.3 -> 60.4.0
Date: Sat, 05 Jan 2019 06:17:11 +0000
Message-ID: <53437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53437
X-GitHub-Login: taku0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

NOTE: `thunderbird-bin` is broken in my environment. If you cannot run it, please merge only `thunderbird` package.

- bugfixes and other updates

https://www.thunderbird.net/en-US/thunderbird/60.4.0/releasenotes/

Running `thunderbird-bin` results in the following error:
```
ExceptionHandler::GenerateDump cloned child 25218
ExceptionHandler::SendContinueSignalToChild sent continue signal to child
ExceptionHandler::WaitForContinueSignal waiting for continue signal...
```
Adding `libxcb`, `ibXcursor`, and `libXi` doesn't help.  It doesn't work with a fresh profile. With `--headless` option, the error is not produced.

The `thunderbird` package works fine.

###### Things done

- [X] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [X] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [X] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Assured whether relevant documentation is up to date
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/53437
base-commit: c620278b63b502492a5c6e5ae303988fd97a4da8
