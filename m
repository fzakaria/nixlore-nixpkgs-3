From: "ahmedtd" <ahmedtd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] makeWrapper: Fail loudly when misused
Date: Sun, 16 Apr 2017 05:38:17 +0000
Message-ID: <24944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24944
X-GitHub-Login: ahmedtd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

On Wednesday, I tried to run `hexl-mode` in emacs, and four days later, here I am.

This pull request does two things to `makeWrapper` and `wrapProgram`:
  - First, `makeWrapper` checks that the file it is trying to wrap is a normal, executable file.  If not, it dies with a (sometimes) useful backtrace.  This prevents us from trying to wrap insane things like directories and `.pyc` files.
  - Secondly, `makeWrapper` dies with a backtrace on unsupported arguments.

Additionally, there are some follow-on commits that resolve misuses of `makeWrapper` that I ran into while getting emacs to build.

This pull request resolves #24445 and #3277.

Open question: This pull request will convert a lot of currently-silent breakage into build failures.  Will `nox-review wip` be sufficient to shake all of these issues out?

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
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/24944
base-commit: 3e981b9e33141ec8bafd8ecf36cde9cbafaac180
