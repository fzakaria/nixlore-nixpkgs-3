From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] tests: Logs timing in tests
Date: Sat, 12 Jan 2019 03:38:14 +0000
Message-ID: <53827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53827
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

This is done in two ways:

 * Cherry-picks a particular issue (connecting to guest) and time how long it takes.
 * Time every nest in the logs

The first timing is to track a specific event which *might* be the cause of our spurious failures in tests. That is, the `alarm 300` might be too conservative on the build servers. Without data we cannot know.

The second part is to help track down issues in tests, hopefully tracking down whatever increase in time happened. The time was added as a log line at the end of the nest since there seems to be no way (with the current implementation) to add it as an attribute to the nest tag, since the XML writer thing seems to be made that way; we would have to defer writing the log until the nesting was closed. This should be generally machine-parseable, but I'm not entirely confident whether it should be implemented in another way to allow machine parsing.

**Screenshot**
![image](https://user-images.githubusercontent.com/132835/51068812-73772300-15f1-11e9-93b1-bd7dda3cb154.png)

###### Things done

- ✔️ Tested using sandboxing [](([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox)) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - ✔️ NixOS
   - 🔲 macOS
   - 🔲 other Linux distributions
- ✔️ Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- 🔲 Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- 🔲 Tested execution of all binary files (usually in `./result/bin/`)
- 🔲 Determined the impact on package closure size (by running `nix path-info -S` before and after)
- ✔️ Assured whether relevant documentation is up to date
- ✔️ Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/53827
base-commit: 73625f25223b47af03a372acaa2b8044b118ad3f
