From: "xbreak" <xbreak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] sloccount: Wrap shell scripts
Date: Thu, 16 May 2019 16:08:47 +0000
Message-ID: <61597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61597
X-GitHub-Login: xbreak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

`sloccount` scripts are not wrapped so invoking `sloccount` fails because it doesn't find its companion scripts and binaries:
```
$ sloccount .
/nix/store/ankhdwbyalcvh3xm3kswzm57wyy9cysm-sloccount-2.26/bin/sloccount: line 215: make_filelists: command not found
```
I avoid wrapping the compiled binaries (`c_count`, `java_count` and `jsp_count` for example) because they don't seem to need it. I can change this to wrap everything as well if it's preferable.

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [x] other Linux distributions (CentOS 7.4 single user)
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [x] *Tested execution of a number of scripts and binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Assured whether relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

\* I also ran `sloccount` on the sloccount provided "testcode" as well, which exercises a number of languages,  without problems.

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/61597
base-commit: 79e492e7fdb652fc500c08b73c6091d40e013483
