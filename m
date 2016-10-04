From: "samuelrivas" <samuelrivas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] crafty: 23.4 -> 25.0.1 (and: fix the build, remove obsolete options)
Date: Tue, 04 Oct 2016 18:02:46 +0000
Message-ID: <19229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19229
X-GitHub-Login: samuelrivas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Crafty doesn't build, among other reasons because it cannot download part of the sources
###### Things done
- [ ] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
  - [x] NixOS
  - [ ] OS X
  - [x] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
- Download URLs changed to www.craftychess.com
- crafty 23.4 doesn't quite build, updated to latest
- Modify the wrapping script so that the books are in the user's home (so that
  they can be easily modified and also so that crafty can learn)
- End game table bases are no longer available (should be built) removed from
  now
- Platform specific targets changed, I can only test linux, so removed darwin
  for now
- The enormous pgn is no longer available, removed

update urls

move the books to HOME

So that learning works and we can modify books to control openings

remove leftovers

Delete unused parts

I have no idea how to build for ios, so I fixed linux build only (ios build was
broken anyway, so I removed it)

I couldn't find the new end game table bases, so I removed them for now.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/19229
base-commit: 2040d3f391d454dbf12e7e2ce93501ae73f19a9d
