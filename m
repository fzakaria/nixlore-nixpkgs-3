From: "thblt" <thblt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: texlive.combined.scheme-full doesn't install biber
Date: Sat, 09 Jun 2018 13:26:57 +0000
Message-ID: <41752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41752
X-GitHub-Login: thblt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Installing `texlive.combined.scheme-full` doesn't install biber.  Biber is a part of a normal tex installation, and should be installed if the biblatex package is installed. 

### Steps to reproduce

```
$ nix-shell -p texlive.combined.scheme-full --pure
$ biber
The program ‘biber’ is currently not installed. You can install it by typing:
  nix-env -iA nixos.biber
```

## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.

 - system: `"x86_64-linux"`
 - host os: `Linux 4.16.14, NixOS, 18.03.132610.49a6964a425 (Impala)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.0.2`
 - channels(thblt): `""`
 - channels(root): `"nixos-18.03.132610.49a6964a425"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/41752
