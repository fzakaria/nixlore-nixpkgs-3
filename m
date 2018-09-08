From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] texlive: Adds patch for missing synctex header. (Fixes zathura build)
Date: Sat, 08 Sep 2018 16:28:38 +0000
Message-ID: <46376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46376
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

This seems like a known issue as other distributions (ArchLinux here)
have patches fixing the issue.

This hopefully fixes more than one dependant builds for ZHF 18.09. #45960

~~This is marked **WIP** because I'll be using ofborg's output to figure out other affected packages, and see if there are issues... Though I expect the list to be a bit big since texlive is deeply entrenched.~~

With a superficial look, it seems to only fix zathura builds.

###### Things done

- ✔️ Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - ✔️ NixOS
   - ⬜ macOS
   - ⬜ other Linux distributions
- ⬜ Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- ⬜ Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- ⬜ Tested execution of all binary files (usually in `./result/bin/`)
- ⬜ Determined the impact on package closure size (by running `nix path-info -S` before and after)
- ✔️ Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

* * *

### zathura notes

My current tests are that zathura builds, and starts. It seems that zathura could have other issues than that, making it subtly broken, while building. (Alternatively, I could be using it wrong.)

In the console:
```
error: Can not copy to temporary file: Operation not supported
```
In zathura's gui
```
Could not read file from GIO and copy it to a temporary file.
```
I expect fully that those are *irrelevant* to the change from this PR.

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/46376
base-commit: 16650af8c34e468cee61d6826c72cbc79eb114c2
