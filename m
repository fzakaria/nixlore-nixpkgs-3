From: "limeytexan" <limeytexan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] Multiple modules in support of POE-1.367
Date: Tue, 20 Feb 2018 13:23:03 +0000
Message-ID: <35218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35218
X-GitHub-Login: limeytexan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

POE: init at 1.367
POETestLoops: init at 1.360
TestPodNo404s: init at 0.02

Note that I encountered bugs as part of this effort as documented in the following CPAN bug tickets:

* https://rt.cpan.org/Ticket/Display.html?id=124495: POE-1.367 failed t/10_units/01_pod/03_pod_no404s.t
* https://rt.cpan.org/Ticket/Display.html?id=124496: POE-1.367 failed t/10_units/01_pod/04_pod_linkcheck.t

... and these bugs are addressed by the perl-POE-1.367-pod_no404s.patch and perl-POE-1.367-pod_linkcheck.patch files included with this patch, both of which have been submitted as PRs to https://github.com/rcaputo/poe.

###### Motivation for this change

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [X] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [X] Tested execution of all binary files (usually in `./result/bin/`)
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/35218
base-commit: f0fe7bae99ebe7b23a231738352ca7d196917747
