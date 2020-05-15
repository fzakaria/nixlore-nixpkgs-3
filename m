From: "RomanSharapov" <RomanSharapov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/buildbot: enable configurable rotation of twistd.log files
Date: Fri, 15 May 2020 03:43:20 +0000
Message-ID: <87861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87861
X-GitHub-Login: RomanSharapov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
In the current implementation, there's no possibility to modify the default parameters for twistd.log rotation.

[By default](https://twistedmatrix.com/documents/8.2.0/api/twisted.python.logfile.LogFile.html), twistd daemon rotates log files when they reach 1M and keep all of them what leads to generating a ton of log files in the _buildbotDir_ folder.

In order to avoid disk overflow and have a predictable log rotation, I created this patch which parametrizes log rotation settings and tailors them into _buildbot.tac_ file which is used by twisd daemon.

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [x] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/87861
base-commit: d0ef94bfd80a376528a3e06a8946f0e1300596c0
