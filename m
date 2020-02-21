From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] pulseaudio-dlna: add missing setuptools dep
Date: Fri, 21 Feb 2020 06:13:05 +0000
Message-ID: <80693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80693
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
to fix:
```
$ ./results/pulseaudio-dlna/bin/pulseaudio-dlna --help
Traceback (most recent call last):
  File "/nix/store/sr9x9f05qka1pvchv6pr3c8rmak9128b-pulseaudio-dlna-2017-11-01/bin/.pulseaudio-dlna-wrapped", line 6, in <module>
    from pulseaudio_dlna.__main__ import main
  File "/nix/store/sr9x9f05qka1pvchv6pr3c8rmak9128b-pulseaudio-dlna-2017-11-01/lib/python2.7/site-packages/pulseaudio_dlna/__init__.py", line 21, in <module>
    import pkg_resources
ImportError: No module named pkg_resources
```
related PR: https://github.com/NixOS/nixpkgs/pull/80691
###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).
```
[2 built, 0.0 MiB DL]
https://github.com/NixOS/nixpkgs/pull/80693
1 package built:
pulseaudio-dlna
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/80693
base-commit: a9ef3e3f48591ff6931946e4dec4382d52aed31d
