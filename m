From: "Fuuzetsu" <Fuuzetsu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?=E2=80=98gpg=E2=80=99_binary_no_longer_exists?=
Date: Fri, 18 Jul 2014 00:20:19 +0000
Message-ID: <3311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3311
X-GitHub-Login: Fuuzetsu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
[shana@lenalee:~/programming/haddock]$ gpg
The program ‘gpg’ is currently not installed. It is provided by
several packages. You can install it by typing one of the following:
  nix-env -i gnupg
  nix-env -i gnupg1compat
```

I already have `gnupg` is a system package but whatever, I tried to `-i` it again:

```
[shana@lenalee:~/programming/haddock]$ nix-env -qaP | grep gnupg
nixos.pkgs.gnupg1orig                                                           gnupg-1.4.17
nixos.pkgs.gnupg                                                                gnupg-2.0.24
nixos.pkgs.gnupg2_1                                                             gnupg-2.1pre-git20120407
nixos.pkgs.gnupg1                                                               gnupg1compat-0

[shana@lenalee:~/programming/haddock]$ nix-env -i gnupg
installing `gnupg-2.0.24'
building path(s) `/nix/store/r2r3f8paf0xs3q9dm7y21bzjg0j83d8i-user-environment'
created 6551 symlinks in user environment

[shana@lenalee:~/programming/haddock]$ gpg
The program ‘gpg’ is currently not installed. It is provided by
several packages. You can install it by typing one of the following:
  nix-env -i gnupg
  nix-env -i gnupg1compat
```

Seems like something needs updating.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/3311
