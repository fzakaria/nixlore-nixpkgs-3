From: "pbogdan" <pbogdan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] ruby_2_2: 2.2.7 -> 2.2.8
Date: Sat, 07 Oct 2017 19:38:08 +0000
Message-ID: <30202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30202
X-GitHub-Login: pbogdan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For multiple CVE's:

- CVE-2017-0898
- CVE-2017-10784
- CVE-2017-14033
- CVE-2017-14064

See https://www.ruby-lang.org/en/news/2017/09/14/ruby-2-2-8-released/

###### Motivation for this change

A follow up on https://github.com/NixOS/nixpkgs/pull/29417 & https://github.com/NixOS/nixpkgs/commit/85049c5aad2ad3b82260019c205821f64b71c9e3 to address the same issues in 2.2 branch of Ruby.

/cc @manveru @zimbatm

As an aside - would it be appropriate to backport https://github.com/NixOS/nixpkgs/commit/85049c5aad2ad3b82260019c205821f64b71c9e3 to stable as was done with https://github.com/NixOS/nixpkgs/pull/29417 (with 2_3 being default Ruby version AFAICT)?

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] Linux
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/30202
base-commit: f46b30e9b87aadae28ecaa300b4bc3755307ff8b
