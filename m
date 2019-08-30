From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] make_ext4fs: init at unstable-2017-05-21
Date: Fri, 30 Aug 2019 03:09:23 +0000
Message-ID: <67744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67744
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

The upstream tools for ext4 does not create reproducible images. [`make_ext4fs`](), from the OpenWRT project (initially from the now merged LEDE project) [is recommended by Reproducible Builds](https://reproducible-builds.org/docs/system-images/) for the purpose of reproducibly producing ext4fs filesystems.

This is needed if we want `sd_image` to be reproducible. This is also [work needed towards mobile-nixos](https://github.com/samueldr/mobile-nixos/tree/feature/image-builder).

###### Things to do

 * [ ] **Have other contributors review the patches.**

I have [written a patch adding support to specify an UUID](https://github.com/mobile-nixos/make_ext4fs/compare/feature/UUID). I do not think I should be trusted with bare C. I want both stylistic review (though desire it to be good for use upstream) and a security review. Though, I figure the security issues are likely of extremely low severity, if any. I may have done a off-by-one or two in the code, though from testing if there are they are benign.

This is the *only* reason this PR is a draft. The quality of the patches are still unknown. Once the patches have been reviewed I will do the process with upstream to get them upstreamed.

###### Things done

- ☑️ Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - ☑️ NixOS
   - 🔲 macOS
   - 🔲 other Linux distributions
- 🔲 Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- ☑️ Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- ☑️ Tested execution of all binary files (usually in `./result/bin/`)
- ☑️ Determined the impact on package closure size (by running `nix path-info -S` before and after)
- ☑️ Ensured that relevant documentation is up to date
- ☑️ Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

Of note: I have a test harness in the image-builder work for mobile-nixos which tests software. It will continue testing it while I expand the scope of the image building. Additionally, that image-builder infra is intended to be upstreamed in NixOS proper.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/67744
base-commit: 8a388c82969263152d815c96fdfae3a1e242a757
