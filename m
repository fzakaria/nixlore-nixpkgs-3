From: "lufia" <lufia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] google-cloud-sdk: support x86_64-darwin
Date: Mon, 13 Feb 2017 13:07:12 +0000
Message-ID: <22738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22738
X-GitHub-Login: lufia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

I'd like to use *gcloud* command on macOS.

###### Things done

Though I've tested with `build-use-sandbox = true` environment, installation stops with an error:

> error: while setting up the build environment: changing into ‘/private/var/folders/nm/l0vy_ycj3pn0xzchk6hfyt140000gn/T/nix-build-python2.7-crcmod-1.7.drv-0’: No such file or directory

This problem seems to be NixOS/nix#759

- [ ] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
   - [x] macOS
   - [x] No changes for other platforms
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/22738
base-commit: b4cd251c54e8a07cfcb8cb46c53083f2f6c7a573
