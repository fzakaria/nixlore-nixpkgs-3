From: "zackelan" <zackelan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Arcanist broken after 19.03 -> 19.09 upgrade due to PHP 7.2 -> 7.3 upgrade
Date: Thu, 10 Oct 2019 23:32:52 +0000
Message-ID: <70947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/70947
X-GitHub-Login: zackelan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
19.09 upgraded the default PHP version from 7.2 to 7.3. However, 19.09 has an outdated version of Arcanist (a command-line code-review tool) that has a bug which causes it to fail when run under 7.3:

https://discourse.phabricator-community.org/t/arc-diff-fails-on-incompatible-linter-rule-with-php7-3/2198

**To Reproduce**
Steps to reproduce the behavior:
1. Add `arcanist` to `environment.systemPackages` on NixOS 19.09
2. `git clone https://github.com/phacility/arcanist.git` (you need a repo that's enabled for Phabricator code reviews, and this one is as good as any)
3. `cd arcanist; arc lint --trace`
```
 ARGV  '/nix/store/2jwmvpzc6vdjbnbg2pxyj3c7rpg9i38k-arcanist-20180916/libexec/arcanist/bin/../scripts/arcanist.php' 'lint' '--trace'
 LOAD  Loaded "phutil" from "/nix/store/2jwmvpzc6vdjbnbg2pxyj3c7rpg9i38k-arcanist-20180916/libexec/libphutil/src".
 LOAD  Loaded "arcanist" from "/nix/store/2jwmvpzc6vdjbnbg2pxyj3c7rpg9i38k-arcanist-20180916/libexec/arcanist/src".
Config: Reading user configuration file "/home/zack/.arcrc"...
Config: Did not find system configuration at "/etc/arcconfig".
Working Copy: Reading .arcconfig from "/home/zack/src/arcanist/.arcconfig".
Working Copy: Path "/home/zack/src/arcanist" is part of `git` working copy "/home/zack/src/arcanist".
Working Copy: Project root is at "/home/zack/src/arcanist".
Config: Did not find local configuration at "/home/zack/src/arcanist/.git/arc/config".
Loading phutil library from '/home/zack/src/arcanist/src'...
 VERY META  You are running one copy of Arcanist (at path "/nix/store/2jwmvpzc6vdjbnbg2pxyj3c7rpg9i38k-arcanist-20180916/libexec/arcanist") against another copy of Arcanist (at path "/home/zack/src/arcanist"). Code in the current working directory will not be loaded or executed.
>>> [0] (+0) <exec> $ git rev-parse --verify HEAD^
<<< [0] (+4) <exec> 4,904 us
>>> [1] (+5) <exec> $ git rev-parse --abbrev-ref --symbolic-full-name '@{upstream}'
<<< [1] (+9) <exec> 4,209 us
>>> [2] (+9) <exec> $ git cat-file -t 'origin/master'
<<< [2] (+13) <exec> 4,181 us
>>> [3] (+13) <exec> $ git merge-base 'origin/master' HEAD
<<< [3] (+17) <exec> 3,721 us
>>> [4] (+17) <exec> $ git diff --no-ext-diff --no-textconv --submodule=short --raw '3cdfe1fff806d2b54a2df631cf90193e518f42b7' HEAD --
<<< [4] (+21) <exec> 4,243 us
>>> [5] (+21) <exec> $ git --version
<<< [5] (+26) <exec> 4,495 us
>>> [6] (+26) <exec> $ git status --porcelain=2 -z
<<< [6] (+34) <exec> 8,185 us

[2019-10-10 23:17:18] EXCEPTION: (Exception) Error while loading file "/nix/store/2jwmvpzc6vdjbnbg2pxyj3c7rpg9i38k-arcanist-20180916/libexec/arcanist/src/lint/linter/xhpast/rules/ArcanistPHPCompatibilityXHPASTLinterRule.php": "continue" targeting switch is equivalent to "break". Did you mean to use "continue 2"? at [<phutil>/src/moduleutils/PhutilBootloader.php:277]
arcanist(), phutil()
  #0 PhutilBootloader::executeInclude(string) called at [<phutil>/src/moduleutils/PhutilBootloader.php:213]
  #1 PhutilBootloader::loadLibrarySource(string, string) called at [<phutil>/src/symbols/PhutilSymbolLoader.php:381]
  #2 PhutilSymbolLoader::loadSymbol(array) called at [<phutil>/src/symbols/PhutilSymbolLoader.php:256]
  #3 PhutilSymbolLoader::selectAndLoadSymbols() called at [<phutil>/src/symbols/PhutilSymbolLoader.php:324]
  #4 PhutilClassMapQuery::execute() called at [<arcanist>/src/lint/linter/xhpast/ArcanistXHPASTLinterRule.php:15]
  #5 ArcanistXHPASTLinterRule::loadAllRules() called at [<arcanist>/src/lint/linter/ArcanistXHPASTLinter.php:14]
  #6 ArcanistXHPASTLinter::__construct()
  #7 ReflectionClass::newInstance() called at [<phutil>/src/utils/utils.php:748]
  #8 newv(string, array) called at [<phutil>/src/symbols/PhutilSymbolLoader.php:328]
  #9 PhutilSymbolLoader::loadObjects() called at [<phutil>/src/symbols/PhutilClassMapQuery.php:239]
  #10 PhutilClassMapQuery::loadMap() called at [<phutil>/src/symbols/PhutilClassMapQuery.php:179]
  #11 PhutilClassMapQuery::execute() called at [<arcanist>/src/lint/engine/ArcanistConfigurationDrivenLintEngine.php:143]
  #12 ArcanistConfigurationDrivenLintEngine::loadAvailableLinters() called at [<arcanist>/src/lint/engine/ArcanistConfigurationDrivenLintEngine.php:32]
  #13 ArcanistConfigurationDrivenLintEngine::buildLinters() called at [<arcanist>/src/lint/engine/ArcanistLintEngine.php:166]
  #14 ArcanistLintEngine::run() called at [<arcanist>/src/workflow/ArcanistLintWorkflow.php:337]
  #15 ArcanistLintWorkflow::run() called at [<arcanist>/scripts/arcanist.php:394]
```
**Expected behavior**
Should work as it did on 19.03 - either by pinning that package to use PHP 7.2, or upgrading Arcanist to a newer version.

**Additional context**

Comparable Debian and FreeBSD bugs:
https://bugs.debian.org/cgi-bin/bugreport.cgi?bug=911588
https://bugs.freebsd.org/bugzilla/show_bug.cgi?id=233223

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.78-hardened, NixOS, 19.09.735.8d0dc8d737c (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3`
 - channels(root): `"nixos-19.09.735.8d0dc8d737c"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/70947
