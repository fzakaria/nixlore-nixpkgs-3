From: "luispedro" <luispedro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] eggnog-mapper: init at 1.0.3
Date: Wed, 03 Apr 2019 06:44:51 +0000
Message-ID: <58905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58905
X-GitHub-Login: luispedro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is becoming widely used in bioinformatics. The packaging was inspired by bioconda's packaging at https://github.com/bioconda/bioconda-recipes/tree/master/recipes/eggnog-mapper (namely, the patching of `setup.py`, see also https://github.com/eggnogdb/eggnog-mapper/pull/125)

Using this package requires one of hmmer or diamond to be present (both of which are in nixpkgs). You do not need both of them, but I am not sure if there is a way to specify optional dependencies in nix.

### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)

- Built on platform(s)
   - [x] other Linux distributions

- [x] Tested execution of all binary files (usually in `./result/bin/`)
This package contains Python scripts not binaries; but, yes, I am currently using this package in my work and it works (to the best of my understanding).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/58905
base-commit: d4927384591c7ebbd4ef51e5d0007f77869dd4c5
