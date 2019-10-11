From: "unclechu" <unclechu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: How do I access SELinux Python bindings?
Date: Fri, 11 Oct 2019 14:40:28 +0000
Message-ID: <70980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/70980
X-GitHub-Login: unclechu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can't find any related package [here](https://nixos.org/nixos/packages.html?channel=nixos-19.09) (I mean some separated package, bindings-only, like `python3-libselinux` in Fedora).

That's what I'm trying to do:
```
λ nix-shell -p python3 libselinux --run "python3 -c 'import selinux; print(selinux)'"
Traceback (most recent call last):
  File "<string>", line 1, in <module>
ModuleNotFoundError: No module named 'selinux'
```
These are probably related:
- https://github.com/NixOS/nixpkgs/issues/17808
- https://github.com/NixOS/nixpkgs/pull/17817

But as far as I understand that pull request solves it only for NixOS but not for other OSes which uses Nix, did I get it right?

_P.S. I'm using `nix` under `Fedora Workstation 30._

---
GitHub: https://github.com/NixOS/nixpkgs/issues/70980
