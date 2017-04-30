From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] mkvtoolnix: 9.9.0 -> 11.0.0
Date: Sun, 30 Apr 2017 13:49:28 +0000
Message-ID: <25349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25349
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Update to version 11.0.0.

See:
- [MKVToolNix v11.0.0 released](https://www.bunkus.org/blog/2017/04/mkvtoolnix-v11-0-0-released/)
- [MKVToolNix v10.0.0 released](https://www.bunkus.org/blog/2017/03/mkvtoolnix-v10-0-0-released/)
- [NEWS](https://mkvtoolnix.download/doc/NEWS.md).

Add dependency on Qt’s multimedia component, required for compilation of the GUIs since version 11.0.0.

###### Things done

- [x] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [x] macOS
   - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/25349
base-commit: f099f55e5b9e9bb39db7662b6f1b09000b05d369
