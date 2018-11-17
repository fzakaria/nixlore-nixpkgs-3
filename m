From: "chessai" <chessai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nix repl :r does not actually seem to reload anything
Date: Sat, 17 Nov 2018 16:17:21 +0000
Message-ID: <50512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/50512
X-GitHub-Login: chessai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

nix repl's :r command doesn't seem to actually reload anything. I noticed this issue a few weeks ago, but was busy, and just came across it again.

### Steps to reproduce

```bash
git clone git@github.com:NixOS/nixpkgs
cd nixpkgs
nix repl default.nix

nix-repl> openconnect
«derivation /nix/store/5lyrm0chwnq9dpb2bl7lchmnnkx6qi4f-openconnect-7.08.drv»

# NOW, change pkgs/tools/networking/openconnect/default.nix
# What I did was remove "dev" from outputs, then save the file

nix-repl> :r
Loading 'default.nix'...
Added 9690 variables.

nix-repl> openconnect
«derivation /nix/store/5lyrm0chwnq9dpb2bl7lchmnnkx6qi4f-openconnect-7.08.drv»
# same as before

# NOW, I reverted the "dev" change, and instead changed a character in the hash, then saved the file
# Same problem
nix-repl> openconnect
«derivation /nix/store/5lyrm0chwnq9dpb2bl7lchmnnkx6qi4f-openconnect-7.08.drv»
# same as before
```

## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.

```bash
 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.74, NixOS, 19.03pre154487.0a7e258012b (Koi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.1.3`
 - channels(root): `"nixos-19.03pre158246.6141939d6e0"`
 - channels(chessai): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/50512
