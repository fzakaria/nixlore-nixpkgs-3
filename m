From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] retdec: split up, greatly reduce in size (by default)
Date: Fri, 02 Feb 2018 22:41:07 +0000
Message-ID: <34539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34539
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Due almost entirely to signatures in "retdec-support",
retdec is too large for the binary cache :(.

This makes retdec much less convenient to install/use,
requiring both a giant download followed by building
LLVM and the many vendored dependencies.

Upstream has improved the dependency situation
significantly (not in a tagged release yet),
leaving the signatures to account for.

This PR significantly reduces the footprint by
optionally removing the PE (Windows) signatures
which brings the uncompressed signature size
down from 3.8GB to a much more manageable 642MB.

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

In the future it might be neat to split the signatures into multiple packages
(ELF, PE, maybe by architecture...) and use a setup-hook or something to
convince retdec to use whatever has been installed; this would also
make it possible to add/remove/update signatures independently from
building/upgrading retdec itself.

(at least within signature compatibility limits, not sure)

Anyway that's a possible future :).

for now, let's just make this sane for folks to use :).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/34539
base-commit: 00cafb4c8d48641a7048d9652b70ec12234601a4
