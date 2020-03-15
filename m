From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] cheesecutter: init at unstable-2019-12-06
Date: Sun, 15 Mar 2020 16:48:55 +0000
Message-ID: <82666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82666
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Packaging more FOSS chiptune tracker, see https://github.com/NixOS/nixpkgs/issues/81815.

Last proper releases are blocked by the lack of GDC in nixpkgs (usage of legacy D syntax that ldc and dmd refuse to accept). Fortunately, master actually compiles under non-GDC compilers, though the alternative stereo version that the releases are exposing via tags is lacking behind in commits.

If the stereo version is desired as well, I can look into that though.

I patched out references to a function that uses Dlang's `__DATE__`, which would display the date of the build in the top-left corner of the application (i.e., "Mar 15 2020"). My thought behind that was to reduce differences between rebuilds without version updates, though I can drop the patch if you think it's not that big of a deal.

Also packaged the ACME Cross-Assembler, as it's a build-time dependency of the tool that assembles the module data into a C64 file. I haven't extensively tested it, but the assembler itself works fine in CheeseCutter's Makefile, and an assembled SID file sounds okay as well.

cc @fgaz 

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/82666
base-commit: baeb670ce21d01b18cd11d67d4bd6b9b9edea6ee
