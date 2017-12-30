From: "wchresta" <wchresta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] steam: add wrapper testing for libGL
Date: Sat, 30 Dec 2017 20:33:13 +0000
Message-ID: <33213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33213
X-GitHub-Login: wchresta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Failing to set hardware.opengl.driSupport32Bit will lead to a
confusing error message about missing libGL.so.1 as described in #19518


###### Things done
We include a wrapper around the steam bin to test for working 32bit 
opengl with glxinfo. When failing, we display a proper warning hinting 
towards the option.

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
Tested on local NixOS machine by activating/deactivating hardware.opengl.driSupport and hardware.opengl.driSupport32Bit. In all cases it gave the expected result:
```
[nix-shell:~/src/nixpkgs]$ steam
*** WARNING: Test for 32-bit libGL unsuccessful.
             This could mean you forgot to activate hardware.opengl.driSupport32Bit
cp: cannot create regular file '/home/user/.local/share/Steam/bootstrap.tar.xz': Permission denied
Running Steam on nixos 17.09.2476.53e6d671a96 64-bit
STEAM_RUNTIME has been set by the user to: /steamrt
Pins potentially out-of-date, rebuilding...
mkdir: cannot create directory ‘/nix/store/rcdiw6bpzdx4i3lqj4pyz546svjlqc96-steam-fhs/steamrt/pinned_libs_32’: Read-only file system
mkdir: cannot create directory ‘/nix/store/rcdiw6bpzdx4i3lqj4pyz546svjlqc96-steam-fhs/steamrt/pinned_libs_64’: Read-only file system
Error: You are missing the following 32-bit libraries, and Steam may not run:
libGL.so.1
Error:
You are missing the following 32-bit libraries, and Steam may not run:
libGL.so.1
Press enter to continue: ^C
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/33213
base-commit: a9f118914fe57ae6b45719717157878037d98373
