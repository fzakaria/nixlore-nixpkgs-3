From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] libircclient: disable on darwin
Date: Sun, 19 Mar 2017 15:13:15 +0000
Message-ID: <24059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24059
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

libircclient does not compile on darwin and caused my unrelated [pr check](https://travis-ci.org/NixOS/nixpkgs/jobs/212687818) to fail.

Its `src/Makefile.in` has
```
libircclient.so: libircclient.o
	$(CC) -shared -s -Wl,-soname,libircclient.so.$(APIVERSION) -o libircclient.so libircclient.o @LDFLAGS@ @LIBS@
```
which fails with
```
clang -shared -s -Wl,-soname,libircclient.so.1 -o libircclient.so libircclient.o
ld: warning: option -s is obsolete and being ignored
ld: unknown option: -soname
clang-3.7: error: linker command failed with exit code 1 (use -v to see invocation)
```

###### Things done

- [x] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [x] macOS
   - [x] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/24059
base-commit: a4c5fc068aa0bed04f1d17ba3630a0057c0b8499
