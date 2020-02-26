From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] WIP: mutt-ics: Init at 2020-02-26
Date: Wed, 26 Feb 2020 11:57:35 +0000
Message-ID: <81111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81111
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

If someone with a bit more python packaging experience could have a look? The package builds, but execution fails with
```
$ ./result/bin/mutt-ics 
Traceback (most recent call last):
  File "/nix/store/jsm145nay5iy9sg3k1nrmz8yv4r8p1r8-mutt-ics-2020-02-26/bin/.mutt-ics-wrapped", line 6, in <module>
    from mutt_ics.mutt_ics import entry_point
  File "/nix/store/jsm145nay5iy9sg3k1nrmz8yv4r8p1r8-mutt-ics-2020-02-26/lib/python3.7/site-packages/mutt_ics/mutt_ics.py", line 8, in <module>
    from dateutil import tz
ModuleNotFoundError: No module named 'dateutil'
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/81111
base-commit: bee470ef9a8dc8af085e89135be94875552198f7
