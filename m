From: "das-g" <das-g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] qscintilla: Fix qt4 build
Date: Tue, 22 Oct 2019 08:44:48 +0000
Message-ID: <71646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71646
X-GitHub-Login: das-g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport of #70391

###### Motivation for this change
Make applications that need qscintilla and qt4 available on release 19.09

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip -s -b release-19.09"`
  - not quite sure what to make of the result (see below)
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Notify maintainers

cc @peterhoeg

#### `nix-review` output

terminal output (click to expand)
```
$ git fetch --force https://github.com/NixOS/nixpkgs release-19.09:refs/nix-review/0
$ git worktree add /home/das-g/.cache/nix-review/rev-02351ddb3a528383f7e42bc4b0eda9f2f631c525-dirty-5/nixpkgs 02351ddb3a528383f7e42bc4b0eda9f2f631c525
Preparing worktree (detached HEAD 02351ddb3a5)
HEAD is now at 02351ddb3a5 Merge pull request #71600 from aanderse/zabbix
$ nix-env -f /home/das-g/.cache/nix-review/rev-02351ddb3a528383f7e42bc4b0eda9f2f631c525-dirty-5/nixpkgs -qaP --xml --out-path --show-trace
Applying `nixpkgs` diff...
<stdin>:36: trailing whitespace.
 
<stdin>:38: trailing whitespace.
 
<stdin>:38: new blank line at EOF.
+
warning: 3 lines add whitespace errors.
$ nix-env -f /home/das-g/.cache/nix-review/rev-02351ddb3a528383f7e42bc4b0eda9f2f631c525-dirty-5/nixpkgs -qaP --xml --out-path --show-trace --meta
$ nix build --no-link --keep-going --max-jobs 8 --option build-use-sandbox true -f /home/das-g/.cache/nix-review/rev-02351ddb3a528383f7e42bc4b0eda9f2f631c525-dirty-5/build.nix
warning: ignoring the user-specified setting 'sandbox', because it is a restricted setting and you are not a trusted user
builder for '/nix/store/8y51iagi8zrm6kw6415yk9mzh4zsc6jb-octave-4.3.0pre23269.drv' failed with exit code 2; last 10 log lines:
  updating oct-tex-parser.tab.cc
  updating oct-tex-parser.tab.hh
  /nix/store/p6yrqh9awh62n8h1dihim6463fkkd8aw-gnused-4.7/bin/sed: can't read libinterp/corefcn/oct-tex-parser.cc-t: No such file or directory
  make: *** [Makefile:30454: libinterp/corefcn/oct-tex-parser.h] Error 2
  make: *** Waiting for unfinished jobs....
  updating oct-parse.output
  updating oct-parse.tab.cc
  updating oct-parse.tab.hh
  /nix/store/p6yrqh9awh62n8h1dihim6463fkkd8aw-gnused-4.7/bin/sed: can't read libinterp/parse-tree/oct-parse.cc-t: No such file or directory
  make: *** [Makefile:30454: libinterp/parse-tree/oct-parse.h] Error 2
cannot build derivation '/nix/store/85n5br9l0pn4b9yfyl9cwgrs37f81dgq-env.drv': 1 dependencies couldn't be built
[0 built (1 failed)]
error: build of '/nix/store/85n5br9l0pn4b9yfyl9cwgrs37f81dgq-env.drv' failed
1 package failed to build:
octaveHg

7 package were build:
minc_widgets octave octaveFull python27Packages.qscintilla qscintilla sqliteman tortoisehg

$ nix-shell /home/das-g/.cache/nix-review/rev-02351ddb3a528383f7e42bc4b0eda9f2f631c525-dirty-5/shell.nix

```
##### questions about `nix-review` output

* How can a patch that adds just one line have "3 lines" that "add whitespace errors"?
* Was `octaveHg` broken independently? Should it be marked as `broken`?
* Do I have to worry about `warning: ignoring the user-specified setting 'sandbox', because it is a restricted setting and you are not a trusted user`?

---
GitHub: https://github.com/NixOS/nixpkgs/pull/71646
base-commit: c43fe70feb8256b8c4064ee04746739f6a90f88c
