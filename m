From: "deepfire" <deepfire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] vogl: init at 2016-05-13
Date: Sat, 18 Mar 2017 03:00:08 +0000
Message-ID: <24002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24002
X-GitHub-Login: deepfire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Packaging https://github.com/ValveSoftware/vogl -- 

###### Things done

- [x] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [x] Linux (SteamOS)
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

--

Things work, modulo two issues:
- https://github.com/NixOS/nixpkgs/issues/9415 -- for which there now is a partial solution: https://github.com/deepfire/nix-install-vendor-gl
- you need to tick the `Use vogl tool` checkbox in the `Generate trace..` dialog -- no idea about that yet.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/24002
base-commit: fffb511607dadde2340d1b09169949091509a7f5
