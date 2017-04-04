From: "mdaiter" <mdaiter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] suitesparse: refining CUDA support
Date: Tue, 04 Apr 2017 15:28:29 +0000
Message-ID: <24627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24627
X-GitHub-Login: mdaiter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Found some slight errors in the first version of the script. While this did not prevent the enabled CUDA version from completing a successful build, the CUDA build did not properly link against all required libraries. Therefore, this patch fixes the linking between the CUDA-compiled code and all appropriate CUDA libraries necessary to use the library.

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

---
GitHub: https://github.com/NixOS/nixpkgs/pull/24627
base-commit: 9fc14f23b8cc5a4868bb3f78630f0aeb453883ff
