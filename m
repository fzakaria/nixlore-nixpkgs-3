From: "Synthetica9" <Synthetica9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] firefox, nss: enable SSLKEYLOGFILE option
Date: Thu, 11 Oct 2018 10:15:22 +0000
Message-ID: <48204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48204
X-GitHub-Login: Synthetica9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


###### Motivation for this change

See https://developer.mozilla.org/en-US/docs/Mozilla/Projects/NSS/Key_Log_Format:

> Note: starting with NSS 3.24 (used by Firefox 48 and 49 only), the
> SSLKEYLOGFILE approach is disabled by default for optimized builds
> using the Makefile (those using gyp via build.sh are not affected).
> Distributors can re-enable it at compile time though (using the
> NSS_ALLOW_SSLKEYLOGFILE=1 make variable) which is done for the
> official Firefox binaries. (See bug 1188657.) Notably, Debian does not
> have this option enabled, see Debian bug 842292.

This patch fixes that, and allows other programs to also use this
options as they desire, with the `allowSSLKeylogFile` on the nss
package.

(NOTE: this option is NOT enabled by default on Firefox, the user
specifically has to set the SSLKEYLOGFILE environment variable!)

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/48204
base-commit: b6d5930c24b05a063d69111b2b737383bbb4749d
