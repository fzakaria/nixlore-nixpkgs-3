From: "pandaman64" <pandaman64@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] qiskit: init at 0.4.15
Date: Sat, 12 May 2018 08:06:42 +0000
Message-ID: <40395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40395
X-GitHub-Login: pandaman64
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
IBMQuantumExperience: init at 1.9.1
qiskit: init at 0.4.15
qasm2image: init at 0.5.0

This pull request introduces several python libraries for creating quantum programs.
IBMQuantumExperience is an API for IBM Q, IBM's quantum processors.
QISKit is an SDK for developing quantum programs with Python.
qasm2image visualizes quantum programs.

QISKit depends on IBMQuantumExperience and qasm2image on QISKit. So I put them in a single pull request.

Some QISKit's dependencies have a different version from the upstream, so I copied their `default.nix` into QISKit's directory and changed to the appropriate versions.
I'm not sure this is a good workaround.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/40395
base-commit: 3e3a9e661d7ef83f9dfc26d948a12f8ee1334f6d
