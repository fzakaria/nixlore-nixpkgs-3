From: "pmahoney" <pmahoney@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] awscli: 1.10.1 -> 1.10.18
Date: Sat, 09 Apr 2016 03:37:28 +0000
Message-ID: <14551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14551
X-GitHub-Login: pmahoney
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Things done:
- [ ] Tested using sandboxing (`nix-build --option build-use-chroot true` or [nix.useChroot](http://nixos.org/nixos/manual/options.html#opt-nix.useChroot) on NixOS)
- Built on platform(s)
  - [ ] NixOS
  - [ ] OS X
  - [x] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).
###### More

I don't know too much about Python packages. In particular the build of `s3transfer` doesn't appear to have a `tests/` dir, though the [s3transfer repo @ 0.0.1](https://github.com/boto/s3transfer/tree/0.0.1) does...

@copumpkin @grahamc would appreciate a look.
###### Tangent

`python-packages.nix` seems to be getting out of hand...  My meager computer can't run `git blame` on it after several minutes, and GitHub's "blame" button times out as well.

---

_Please note, that points are not mandatory, but rather desired._

And awscli dependencies:

botocore: 1.3.23 -> 1.4.9
s3transfer: init at 0.0.1

---
GitHub: https://github.com/NixOS/nixpkgs/pull/14551
base-commit: bd4720a7d6248ca01996fe801e5edfe5ce1804b7
