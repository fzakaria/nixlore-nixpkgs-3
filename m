From: "dsferruzza" <dsferruzza@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] veracrypt: init at 1.19
Date: Tue, 28 Mar 2017 21:32:40 +0000
Message-ID: <24424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24424
X-GitHub-Login: dsferruzza
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

[TrueCrypt](https://en.wikipedia.org/wiki/TrueCrypt) has been discontinued for several years.
This PR adds a package for [VeraCrypt](https://en.wikipedia.org/wiki/VeraCrypt), a maintained fork of TrueCrypt.

I used `truecrypt` [package](https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/misc/truecrypt/default.nix) as a start, and tried to create a nice package; but I'm a beginner so I guess not everything is perfect.
I would be happy to have feedback and advices!

I tested this package on NixOS.
I was able to successfully do the following steps:
- run VeraCrypt
- create a container
- mount it
- store a file in it
- unmount it
- move it to another computer running another OS with an official binary version of VeraCrypt
- mount it
- recover my file

I let the `maintainers` field empty.
I don't know if I should add myself, or @viric (the `truecrypt` package maintainer), or someone else.

###### Things done

- [ ] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/24424
base-commit: 2c5b491ca91463c32160c19dc1365da82709c155
