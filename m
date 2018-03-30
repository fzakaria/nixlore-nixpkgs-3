From: "aperiodic" <aperiodic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] gflags: fix build on case-insensitive filesystems
Date: Fri, 30 Mar 2018 23:50:31 +0000
Message-ID: <38157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38157
X-GitHub-Login: aperiodic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Darwin machines come with a case-insensitive filesystem by default. The
gflags package's source contains a file 'BUILD' and the build process
attempts to create a directory called 'build', which fails on
case-insensitive filesystems.

###### Things done

Add a prePatch hook to rename the BUILD file (which is for use with an unrelated build tool).

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [ ] NixOS
   - [x] macOS
   - [ ] other Linux distributions

- [ ] I did not test compilation of all pkgs that depend on this change because this should not produce a change to any machine code
- [x] Tested execution of the bash completion script in bin
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/38157
base-commit: ab7ba2fc15036c35732a11f70fbd5668e90e23cf
