From: "FlorentBecker" <FlorentBecker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: cannot get backtrace from rustfmt (and presumably other rust programs)
Date: Tue, 17 May 2016 15:33:12 +0000
Message-ID: <15524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15524
X-GitHub-Login: FlorentBecker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

When using rustfmt from nix, if RUST_BACKTRACE is set, rustfmt fails to give me a backtrace when it panics in library code, because it has a hard-coded reference to the build-dir:
```
$ RUST_BACKTRACE=1 rustfmt --write-mode display lib.rs
thread '<main>' panicked at 'explicit panic', /tmp/nix-build-rustfmt-0.4.drv-0/deps/registry/src/-2304f9dd481834b8/syntex_syntax-0.30.0/src/errors/mod.rs:360
stack backtrace:
   1:     0x5650c1107be0 - sys::backtrace::tracing::imp::write::h09d7a562cdce3ef9Xcv
Illegal instruction (core dumped)
```
### Steps to reproduce
```
$ nix-shell -p rustfmt
$ echo titi > toto
$ RUST_BACKTRACE=1 rustfmt --write-mode display toto
thread '<main>' panicked at 'called `Result::unwrap()` on an `Err` value: "expected item, found `titi`"', src/libcore/result.rs:746
stack backtrace:
   1:     0x55b48abbfbe0 - sys::backtrace::tracing::imp::write::h09d7a562cdce3ef9Xcv
Illegal instruction (core dumped)
```
I expect rustfmt to output a nice error rather than panicing (that's rustfmt's bugs), but, failing that, I expect to be able to get a backtrace of that panic (it seems I'm unable to get that because of nixpkgs).
## Technical details
- System: (NixOS: `nixos-version`, Ubuntu/Fedora: `lsb_release -a`, ...) 16.09pre79453.32b7b00 (Flounder)
- Nix version: (run `nix-env --version`) nix-env (Nix) 1.11.2
- Nixpkgs version: (run `nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion`) 16.09pre-git

---
GitHub: https://github.com/NixOS/nixpkgs/issues/15524
