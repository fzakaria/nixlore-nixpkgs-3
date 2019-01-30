From: "bbarker" <bbarker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] pythonPackages.coconut init at 1.4.0
Date: Wed, 30 Jan 2019 16:47:36 +0000
Message-ID: <54952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54952
X-GitHub-Login: bbarker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Adding the coconut extension language for python.

Currently not surewhy this version check error occurs, as `nix-shell` seems to pull in the only version of `pyparsing` that might be satisfied (2.2.0):
```
adding 'coconut-1.4.0.dist-info/top_level.txt'
adding 'coconut-1.4.0.dist-info/RECORD'
removing build/bdist.linux-x86_64/wheel
installing
/tmp/nix-build-python3.6-coconut-1.4.0.drv-0/coconut-1.4.0/dist /tmp/nix-build-python3.6-coconut-1.4.0.drv-0/coconut-1.4.0
Processing ./coconut-1.4.0-py2.py3-none-any.whl
Requirement already satisfied: prompt-toolkit>=1; python_version >= "2.7" in /nix/store/dvrxlf62vllil9p1zyx5a5lj552fsjsc-python3.6-prompt-toolkit-2.0.8/lib/python3.6/site-packages (from coconut==1.4.0) (2.0.8)
Requirement already satisfied: pygments>=2.2; python_version >= "2.7" in /nix/store/87cxgia0p8xywxvfyn0x76gcra1hwbin-python3.6-Pygments-2.2.0/lib/python3.6/site-packages (from coconut==1.4.0) (2.2.0)
Collecting pyparsing<2.2.1,>=2.2.0 (from coconut==1.4.0)
  Could not find a version that satisfies the requirement pyparsing<2.2.1,>=2.2.0 (from coconut==1.4.0) (from versions: )
No matching distribution found for pyparsing<2.2.1,>=2.2.0 (from coconut==1.4.0)
builder for '/nix/store/rjbwkkws2928jc6hsh1xyidygnmgqk9d-python3.6-coconut-1.4.0.drv' failed with exit code 1
error: build of '/nix/store/rjbwkkws2928jc6hsh1xyidygnmgqk9d-python3.6-coconut-1.4.0.drv' failed
brandon@beb82dell0-DevContainer:~/workspace/nixpkgs
$ nix-shell -p python36Packages.pyparsing
these paths will be fetched (0.08 MiB download, 0.42 MiB unpacked):
  /nix/store/ify31q1k4784f6jv5d8mrbdy322ijffj-python3.6-pyparsing-2.2.0
copying path '/nix/store/ify31q1k4784f6jv5d8mrbdy322ijffj-python3.6-pyparsing-2.2.0' from 'https://cache.nixos.org'...

[nix-shell:~/workspace/nixpkgs]$ exit

```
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
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/54952
base-commit: 5b622c115d132772dc9739d35561e184d3375a5d
