From: "schmittlauch" <schmittlauch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pandoc: manpages missing
Date: Tue, 13 Nov 2018 20:56:48 +0000
Message-ID: <50325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/50325
X-GitHub-Login: schmittlauch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

While in other distributions pandoc *does* have a man page, the nixpkgs one doesn't seem to be available. I could find it neither in the pandoc nor the pandoc-data store directories. The expression also does not provide a separate `man` output directory.

#### potential fix

If I knew the supposed output path for man pages, I'd try to set the `cabal configure --mandir=DIR` flag accordingly.

### Steps to reproduce

```
nix-shell -p pandoc --command "man pandoc"                                                                                                                                    
No manual entry for pandoc
```


## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.79, NixOS, 18.09.1228.a4c4cbb613c (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.1.3`
 - channels(root): `"nixos-18.09.1228.a4c4cbb613c, nixos-unstable-19.03pre158246.6141939d6e0"`
 - channels(user): `"home-manager-18.09"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos

---
GitHub: https://github.com/NixOS/nixpkgs/issues/50325
