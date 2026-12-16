From: "rosscarter154" <rosscarter154@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] suitesparse-graphblas: Remove gcc-wrapper when not compiling with Jit
Date: Wed, 16 Dec 2026 18:31:49 +0000
Message-ID: <603331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603331
X-GitHub-Login: rosscarter154
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When compiling without jit on aarch64-linux platforms, we still retained the reference to the gcc-wrapper which drags in a number of dependencies at runtime which are not needed. The solution is to remove the references to the compiler in the fixup phase when not compiling with JIT. This PR also hoists it to a callPackage option so that downstream users can override should they choose to for whatever reason. Proof that we have reduced the runtime closure, first closure is on master, second closure on the head of this PR:
```
nvd diff /nix/store/rllkgjc6k8hfc5q8bsjhmbn9m92vqj95-suitesparse-graphblas-10.5.3 /nix/store/iggdbyf65rc43nfwb12c752rhmz08axf-suitesparse-graphblas-10.5.3
<<< /nix/store/rllkgjc6k8hfc5q8bsjhmbn9m92vqj95-suitesparse-graphblas-10.5.3
>>> /nix/store/iggdbyf65rc43nfwb12c752rhmz08axf-suitesparse-graphblas-10.5.3
Version changes:
[C*]  #1  gcc    16.2.0, 16.2.0-lib, 16.2.0-libgcc -> 16.2.0-lib, 16.2.0-libgcc
[C*]  #2  glibc  2.44-79, 2.44-79-bin, 2.44-79-dev -> 2.44-79
Removed packages:
[R.]  #01  acl                     2.4.0
[R.]  #02  attr                    2.6.0
[R.]  #03  bash                    5.3p20
[R.]  #04  binutils                2.46, 2.46-lib
[R.]  #05  binutils-wrapper        2.46
[R.]  #06  coreutils               9.12
[R.]  #07  expand-response-params  <none>
[R-]  #08  gcc-wrapper             16.2.0
[R.]  #09  gmp                     6.3.0
[R.]  #10  gmp-with-cxx            6.3.0
[R.]  #11  gnugrep                 3.12
[R.]  #12  isl                     0.20
[R.]  #13  libmpc                  1.4.1
[R.]  #14  linux-headers           7.3
[R.]  #15  mpfr                    4.2.2
[R.]  #16  pcre2                   10.49
[R.]  #17  zlib                    1.4
Closure size: 28 -> 7 (1 paths added, 22 paths removed, delta -21, disk usage -334.0MiB).
```
## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [Nixpkgs Release Notes]
  - [ ] Package update: when the change is major or breaking.
- [NixOS Release Notes]
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test
[Nixpkgs Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/doc/release-notes
[NixOS Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes

---
GitHub: https://github.com/NixOS/nixpkgs/pull/603331
base-commit: 0eaefd06b1b3411033e58547c5b82f078c37547f
