From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/10] buildbot: Python 3 support and other improvements
Date: Sat, 01 Sep 2018 01:47:56 +0000
Message-ID: <45890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45890
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

The latest versions of `pylint` and `astroid` do not support Python 2, which breaks buildbot (#45782) because it only supports Python 2 in nixpkgs. Buildbot supports Python 3, but this is potentially a breaking change because buildbot uses Python in its configuration files. Therefore, this PR adds configurable support for Python 2 or 3, which Python 2 being the default. The 1.0 branches of `pylint` and `astroid` are still supported until Python 2's EOL, so they are used to build buildbot with Python 2.

This PR supersedes #45789.

###### Things done

First, I updated and added Python 3 support to `sphinx-jinja`. This mainly required fixing how the tests were run. This commit supersedes #45763.

I updated `tempita` to use a fork that adds Python 3 support. The upstream tempita package appears to be abandoned. This fork is used by the official Arch Linux package of tempita, but is somewhat undesirable because it is not an official release. This commit supersedes #39692.

I updated `astroid` and `pylint` to their latest versions, and added `astroid1` and `pylint1` packages which use the still maintained 1.0 branch of these packages. Because there are a number of different ways to implement packages with multiple versions in Nix, I'm not sure if I chose the best way.

While I was testing I ran into #40273, which is supposedly fixed but does not seem to be (see https://github.com/NixOS/nixpkgs/issues/40273#issuecomment-417730406). To work around this I changed `hyperlink` to not use pytest to run its tests (the default `checkPhase` seems to work fine) and made some changes to `autobahn` (which do not fix the problem, but only one package needs to be fixed for the conflict to be resolved). These changes are not critical, because they should not be necessary once #40273 is truly fixed, but I included them anyway because I believe they result in cleaner derivations.

I then updated all the components of buildbot to 1.3.0. `buildbot-worker` had already been updated by an automated update, but the rest of the components had not. This has happened a number of times recently and sometimes causes problems, especially when `buildbot-pkg` is updated without updating the plugins.

The last commit adds Python 3 support as well as a number of other improvements that I have been running locally for about a year. There are no intentional breaking changes, but I have not tested every possible scenario.

All the buildbot packages are moved to `pythonPackages`. A new `python` attribute is added to each package's passthru, allowing the NixOS module to determine which version of Python to use. The tests are currently disabled for both Python 2 and 3, because a test fails due to what appears to be a bug in buildbot. I attempted to disable the failing test, but this simply causes the error to move to a different test and so on. The error message (see comment above `doCheck = false`) relates to a recently added buildbot feature, so this points to a problem with buildbot.

I changed how the plugin wrapper works, making the wrapped package into a Python module that can be added to a Python environment using `python.withPackages`.

In the `buildbot-master` NixOS module, I switched to directly invoking `twistd` (as was already done with `buildbot-worker`) in order to log to stdout and therefore the systemd journal, rather than a file. I also added a new `pythonPackages` option, which takes a function that is passed to `python.withPackages` and is used to set the service's `PYTHONPATH`. I also generate the twisted tac file within the module, rather than using `create-master` (`create-master` is still necessary to create the database). This gives more control over the initialization process (especially useful for `buildbot-worker`).

In the `buildbot-worker` NixOS module, I made similar improvements to the `PYTHONPATH` handling, but did not add a `pythonPackages` option because workers never run user Python code AFAIK. I also generate the tac file in the module, which makes it possible to implement the `workerPassFile` option (checks one of the boxes in #24288). I also added `hostMessage` and `adminMessage` options, which allow users to declaratively set those messages.

The `buildbot` NixOS test passes, including the commented out daemon test, which supposedly was previously broken. I configured the tests to run with both Python 2 and 3.

I would appreciate it if other buildbot users would test this PR. I have only run the tests and used it with my buildbot deployment, which has a number of customizations with might obscure bugs.

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [x] other Linux distributions
- [x] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/45890
base-commit: 60ae563293ec956d683e3b9a62dbdef46f71437e
