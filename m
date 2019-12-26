From: "hamishmack" <hamishmack@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] darktable: fix missing lensfun files
Date: Thu, 26 Dec 2019 07:47:27 +0000
Message-ID: <76529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76529
X-GitHub-Login: hamishmack
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

When darktable starts we get an error that looks like this:

```
[iop_lens]: could not load lensfun database in `/nix/store/...-darktable-3.0.0/share/lensfun/version_2'!
```

Lens correction fails to work correctly (no thing is found).

###### Things done

A symlink to the `lensfun` database is added in `preFixup`.

It looks like there might be an error in `lensfun` or the darktable
code that uses it. With the missing database fixed the following
error is reported on startup:

```
** (darktable:62412): WARNING **: 00:23:58.558: [Lensfun] /nix/store/fs6lc5pa9jvy15fb3hvjmmdhs9nlsbp2-darktable-3.0.0/share/lensfun/version_2/mil-sigma.xml:35:40: Error on line 35 char 40: Element “mount” was closed, but the currently open element is “”
```

And when the program exits it gives:

```
(darktable:62412): GLib-GObject-CRITICAL **: 00:24:10.429: g_object_unref: assertion 'G_IS_OBJECT (object)' failed
darktable(62412,0x10fdeb5c0) malloc: *** error for object 0x7fac25505400: pointer being freed was not allocated
darktable(62412,0x10fdeb5c0) malloc: *** set a breakpoint in malloc_error_break to debug
Abort trap: 6
```

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [ ] NixOS
   - [x] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Notify maintainers

cc @

---
GitHub: https://github.com/NixOS/nixpkgs/pull/76529
base-commit: c5aacb235067a2303afc56b7e214cc4594946ae1
