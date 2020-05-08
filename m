From: "euank" <euank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] steam: switch to the newer steam-runtime packaging
Date: Fri, 08 May 2020 07:10:50 +0000
Message-ID: <87243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87243
X-GitHub-Login: euank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Valve has started releasing tarballs of the steam runtime. It seems a
lot easier to download and extract a single tarball than to download a
buncha debs, extract them, and splat em around a bit.

Let's just use the runtime they build. It's a buncha random binary
packages either way.

Also, the download url for their debs broke, so there's that too.

###### Motivation for this change

Valve deletes debs from their repos apparently (see  #86892 and #86358).

@tadfisher suggested using the steam-runtime images valve builds in that thread too, and I think it's a great idea!

So yeah, that's what this PR does.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

Note that I don't actually know how to test the steam-runtime stuff fully. I verified that `steam-run` seems to give me an environment that looks right? I think?

I verified that a sample game launched correctly (Factorio specifically) both via steam and via `steam-run`, and it ofc didn't launch outside of the chroot environment.

Running it did print this error: `/home/user/.local/share/Steam/ubuntu12_32/steam-runtime/setup.sh: line 22: zenity: command not found`

I have no clue if that's new because I can't get the old steam package to work because one of the debs won't download.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/87243
base-commit: d78ba41a5604c8e06d40756a2436e52169354d36
