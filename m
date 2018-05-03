From: "voobscout" <voobscout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Package dmd is broken
Date: Thu, 03 May 2018 22:40:58 +0000
Message-ID: <39951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39951
X-GitHub-Login: voobscout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Failed installing dmd
```
warning: path '/nix/store/3jngv6gzm5qyqdlkicxj48gknhxv033c-phobosUnittests-2.067.1' claims to be content-addressed but isn't
error: unexpected end-of-file
```

### Steps to reproduce
```bash
nix-env -iA nixos.dmd
```
or add it to system:
```nix
{ pkgs, config, ... }:

{
  environment.systemPackages = with pkgs ; [ dmd ];
}
```

## Technical details
 - system: `"x86_64-linux"`
 - host os: `Linux 4.16.6, NixOS, 18.03.132192.ce0d9d638de (Impala)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.0.1`
 - channels(admin): `""`
 - channels(root): `"nixos-18.03"`
 - nixpkgs: `/nix/store/2kh4bx71ras3bwwlag3919by0d5hgfvs-nixexprs.tar.xz`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/39951
