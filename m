From: "pbogdan" <pbogdan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] tcptraceroute: init at 1.5beta7
Date: Sat, 20 May 2017 18:08:57 +0000
Message-ID: <25943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25943
X-GitHub-Login: pbogdan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Make tcptraceroute available in nixpkgs.

Notes:

- I'm unsure on version names with suffixes such as beta7. Is it fine as is or would 1.5-beta7 be more appropriate, or perhaps some other variation?
- I don't particularly like the `CFLAGS` hack but no matter what configure flags I try I can't disable static linking. Neither `--disable-static` nor `--enable-static=no` appears to work although I haven't looked into this further.

###### Things done

- [x] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] Linux
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/25943
base-commit: c2dce6a7459f87e499e976dad2c741437cad8fd5
