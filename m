From: "ivanbrennan" <ivanbrennan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] credstash: add standalone Python application
Date: Mon, 10 Dec 2018 00:42:43 +0000
Message-ID: <51807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51807
X-GitHub-Login: ivanbrennan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

I want to use the credstash command-line application, but credstash is currently only offered as a Python library.

In order for this to work, I needed to remove the copy of the library that's placed in `$out/bin` and marked executable during the install phase. Other than the patched shebang and executable bit, it's identical to the library that's installed to `$out/lib/python3.7/site-packages`.

Before postFixup has run `wrapPythonPrograms`, bin/ contains two Python files -- credstash and credstash.py -- where `bin/credstash` is the executable you'd expect a user to invoke from the command-line and `bin/credstash.py` contains the credstash module, which `bin/credstash` imports.

After `wrapPythonPrograms` has run, `bin/credstash` is a shell wrapper around the `bin/.credstash-wrapped` python entrypoint, and `bin/credstash.py` is shell wrapper around the `bin/.credstash.py-wrapped` python module. Invoking `bin/credstash` execs `bin/.credstash-wrapped`, which attempts to import the credstash module from `bin/credstash.py` (now a shell script), rather than either `bin/.credstash.py-wrapped` or `lib/python3.7/site-packages/credstash.py`.

This leads to an error:
```
$ credstash get mykey
Traceback (most recent call last):
  File "/nix/store/hk6yma716w6141lcdh509d6qyyi7zm0i-python3.7-credstash-1.15.0/bin/.credstash-wrapped", line 8, in <module>
    from credstash import main
  File "/nix/store/hk6yma716w6141lcdh509d6qyyi7zm0i-python3.7-credstash-1.15.0/bin/credstash.py", line 2
    export PATH='/nix/store/6lm4gi5iv8fbf1b1mm6g3gfnnv63f1gn-python3-3.7.1/bin:/nix/store/hk6yma716w6141lcdh509d6qyyi7zm0i-python3.7-credstash-1.15.0/bin:/nix/store/2n13gf1zdr39ir5dynxlkqndxgy36g08-python3.7-setuptools-40.4.3/bin:/nix/store/mhnqwpa4y1l81zi4cwx989i8h8z9g67l-python3.7-jmespath-0.9.0/bin:/nix/store/qc6q3a2nv4211wyh7q319v6zzd3ab6pc-python3.7-docutils-0.14/bin'${PATH:+':'}$PATH
              ^
SyntaxError: invalid syntax
```
I was able to resolve this by removing `bin/credstash.py` before the postFixup phase has a chance to wrap anything. Now the executable imports the library correctly:
```
(shell wrapper)
 bin/credstash
       │      (python executable)
       └─> bin/.credstash-wrapped
                  │                        (python library)
                  └─> lib/python3.7/site-packages/credstash.py
```
I tried using `dontWrapPythonPrograms` as an alternative solution, but that leads to a different error because runtime dependency lookups fail:
```
$ credstash get mykey
Traceback (most recent call last):
  File "/run/current-system/sw/bin/credstash", line 7, in <module>
    from credstash import main
  File "/nix/store/8rmldlvlv1z1xl7w02dy7f5qhkzdrg8z-python3.7-credstash-1.15.0/bin/credstash.py", line 26, in <module>
    import boto3
ModuleNotFoundError: No module named 'boto3'
```
Fixes #47751

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [x] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Assured whether relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/51807
base-commit: 995d224f443d19b34855845152b4b4ecae5590e6
