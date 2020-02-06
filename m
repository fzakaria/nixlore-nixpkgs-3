From: "bbigras" <bbigras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] mtail: 3.0.0-rc4 -> 3.0.0-rc34
Date: Thu, 06 Feb 2020 15:38:30 +0000
Message-ID: <79356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79356
X-GitHub-Login: bbigras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
`3.0.0-rc4` is over 2 years old. no release yet...

###### Things done

~~This update has a tiny lie.~~

~~I saw from the manual that `go2nix` is normally used for `goDeps` but on the `go2nix` repo it says to use `vgo2nix` when there a `go.mod` file present.~~

~~The thing is that `vgo2nix` fails with `3.0.0-rc34` but not with master, so I generated the file with master. master only has tiny changes. It's mostly a deps update. (check https://github.com/google/mtail/compare/v3.0.0-rc34...0150dadbe24cbb3cc09cd5859ce8632541fb235a)~~

~~If it's not OK I could another way. I also wanted to switch the package to buildGoModule but I got some problem: https://github.com/NixOS/nixpkgs/issues/79355~~

Also, is gotools needed?

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

/nix/store/z0dk0mhfsni2lpaqpw2pnjgs0y9vzsyl-mtail-3.0.0-rc4-bin	  40.4M
/nix/store/1m6f7yfly52fpa4rwwsvwqkrxmfd7h8a-mtail-3.0.0-rc35	  45.5M

---
GitHub: https://github.com/NixOS/nixpkgs/pull/79356
base-commit: 4f69262c190845ca36de255e857d8b54e2faf4b4
