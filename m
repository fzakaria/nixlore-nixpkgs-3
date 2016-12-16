From: "kierdavis" <kierdavis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] unigine-valley: refactor
Date: Fri, 16 Dec 2016 11:15:55 +0000
Message-ID: <21202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21202
X-GitHub-Login: kierdavis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

I was quite inexperienced with Nix/NixOS when I wrote this expression a couple of months ago. This PR cleans up the expression to be more consistent with other Nix expressions.

###### Things done

- [x] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

Changes:

* Remove unnecessary and un-Nix-y "release version".
* Only run strip over the directory containing binaries and shared libraries, rather than the entire installation directory.
* Change install location from `$out/opt/unigine/valley` to `$out/lib/unigine/valley`.
* Define the above install location in a derivation variable, so that it doesn't have to copy-pasted everywhere.
* Remove debug messages from ELF patching phase.
* Clean up some comments.

There are a few other things that I'd like to fix in the near future, but need some more input:

* The upstream package should work on 32-bit and 64-bit x86 systems; however I think this expression will only work on 64-bit systems, since I've hardcoded the ELF interpreter path to `${stdenv.cc.libc}/lib/ld-linux-x86-64.so.2`. Do I need to use a different ELF interpreter for 32-bit ELFs? If so, what path can it be found at? Alternatively, is choosing an appropriate ELF interpreter already handled somewhere else in nixpkgs, so I can just use something along the lines of `${stdenv.elfInterpreter}` instead?
* This expression only works on NixOS at the moment. Getting it to work on Linux+Nix or macOS+Nix systems would require locating `libGL.so.1` on that system. Is there a built in way to pick the right directory to add to `LD_LIBRARY_PATH` for this, or does this expression need to do the logic itself?
* As requested in #20547, I think it should be straightforward to package Unigine's other graphics benchmarks. Perhaps a single generic expression could be used for all of them.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/21202
base-commit: 8b9ced01812056887a8ea0af9d6d44752b910ed5
