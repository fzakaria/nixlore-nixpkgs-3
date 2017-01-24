From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] mkvtoolnix: 9.6.0 -> 9.8.0
Date: Tue, 24 Jan 2017 21:02:39 +0000
Message-ID: <22111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22111
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

- Update [MKVToolNix](https://mkvtoolnix.download/) to v9.8.0.
- Add a build dependency on drake, because it is not bundled with MKVToolNix anymore since v9.8.0.
- CURL is no longer used by MKVToolNix so the corresponding configure option is not valid anymore.
- Changes: https://mkvtoolnix.download/doc/NEWS.md

###### New build dependency

From now on MKVToolNix needs an external version of the drake package, which is added to the repository in pull request https://github.com/NixOS/nixpkgs/pull/22106.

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
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/22111
base-commit: c9d5e5b34b734361c057a9415b80e0548eaedb3e
