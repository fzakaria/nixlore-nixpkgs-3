From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] python3.pkgs.python-jenkins: 1.4.0 -> 1.5.0
Date: Thu, 05 Sep 2019 18:42:55 +0000
Message-ID: <68161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68161
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
```
35f660a (HEAD -> master, tag: 1.5.0, origin/master, origin/HEAD) Merge "When updating jobs the response body may be empty"
ac7fc35 Merge "Make get_job_info fetch_all_builds work with jobs in folders"
0ab91c7 Remove pin on mock module
748aa20 Update jobs
190fbbb Make get_job_info fetch_all_builds work with jobs in folders
a5615d0 OpenDev Migration Patch
a2c6f6a When updating jobs the response body may be empty
5c28725 Merge "add python 3.6 unit test job"
4a7c4ff Add Python 3.6 classifier to setup.cfg
9f77e68 add python 3.6 unit test job
```
Currently, 2 of the 590 tests fail on Python 3.x. I opened https://bugs.launchpad.net/python-jenkins/+bug/1842963 about that.

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Notify maintainers

cc @Ma27

---
GitHub: https://github.com/NixOS/nixpkgs/pull/68161
base-commit: 734da72661204f5a871db47f5513fdcd681690db
