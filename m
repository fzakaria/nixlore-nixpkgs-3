From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] pythonPackages.jenkins-job-builder: 3.0.1 -> 3.0.2
Date: Mon, 30 Sep 2019 13:37:43 +0000
Message-ID: <70057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70057
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
was reviewing #69825 and noticed:
```
nix-shell:/home/jon/.cache/nix-review/pr-69825]$ ./results/jenkins-job-builder/bin/jenkins-jobs --help
Traceback (most recent call last):
  File "/nix/store/glxjcxidj9lkaf484kmsq9ww67r773jd-python2.7-jenkins-job-builder-3.0.2/bin/.jenkins-jobs-wrapped", line 7, in <module>
    from jenkins_jobs.cli.entry import main
  File "/nix/store/glxjcxidj9lkaf484kmsq9ww67r773jd-python2.7-jenkins-job-builder-3.0.2/lib/python2.7/site-packages/jenkins_jobs/cli/entry.py", line 21, in <module>
    from stevedore import extension
  File "/nix/store/rvbwxscav32rf453ff53586ndfiynmnc-python2.7-stevedore-1.30.1/lib/python2.7/site-packages/stevedore/__init__.py", line 11, in <module>
    from .extension import ExtensionManager
  File "/nix/store/rvbwxscav32rf453ff53586ndfiynmnc-python2.7-stevedore-1.30.1/lib/python2.7/site-packages/stevedore/extension.py", line 17, in <module>
    import pkg_resources
ImportError: No module named pkg_resources
```
Actions:
 - added setuptools to stevedore
 - bumped stevedore version
 - bumped jenkins-job-builder
 - added limited test to jenkins-job-builder
 - made jenkins-job-builder application use python3

closes #69825

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Notify maintainers

cc @

no regressions:
```
[14 built, 10 copied (4.9 MiB), 2.3 MiB DL]
https://github.com/NixOS/nixpkgs/pull/70057
12 package were build:
jenkins-job-builder python27Packages.doc8 python27Packages.jenkins-job-builder python27Packages.stevedore python27Packages.subliminal python27Packages.virtualenvwrapper python37Packages.cliff python37Packages.doc8 python37Packages.optuna python37Packages.stevedore python37Packages.subliminal python37Packages.virtualenvwrapper
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/70057
base-commit: cea78463cdffcf73e12ff716c035c70f89683bef
