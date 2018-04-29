From: "andrewmiller1" <andrewmiller1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: neo4j cannot write to disk
Date: Sun, 29 Apr 2018 22:54:16 +0000
Message-ID: <39690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39690
X-GitHub-Login: andrewmiller1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

neo4j shuts down immediately on start up. I've tried both 3.3.2 and 3.3.4. I've tried both container and

### Steps to reproduce

Put the following in your configuration.nix:

```nix
{ config, lib, pkgs, ... }:
 
 with lib;
 
 { services.neo4j = {
     enable = true;
   };
   
 }
```

Command your shell: `neo4j console`

## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.

```
nix-shell -p nix-info --run "nix-info -m"
these paths will be fetched (20.55 MiB download, 204.50 MiB unpacked):
  /nix/store/1sq8mqjly01pb1nf471phgbgc71v12yy-expand-response-params
  /nix/store/5hszvi0hczzh25mmsz5rkb9qa758c10p-bash-4.4-p12-dev
  /nix/store/9bkj2zjc8jdzwgwdwb5d890hrhrk9d3g-bash-4.4-p12-dev
  /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1
  /nix/store/bkx6rzqciq0sdn1z5liard33ffvv1n3s-bash-4.4-p12-doc
  /nix/store/cmxaqb5cbzy4jk26na842n6hy1s4yn19-binutils-wrapper-2.28.1
  /nix/store/d5ki460cwwydf93f31is95sqpcf334r4-bash-4.4-p12-info
  /nix/store/f1rp3j71id6g6zcmiafrksmw1cgydl9k-bash-4.4-p12-doc
  /nix/store/fskpf2pdlgn4gm2kay7lfbw1cmjil6s3-bash-4.4-p12-man
  /nix/store/gqg2vrcq7krqi9rrl6pphvsg81sb8pjw-gcc-wrapper-7.3.0
  /nix/store/l3nz0167a4xhb78ldcjns5p4dwvlm1cw-stdenv
  /nix/store/lhp5rw0dagi5mgqwr9i3x41240ba4ypz-gnumake-4.2.1
  /nix/store/rf7pnq8qk9bkjpl4s2pm5dm2pk4yqhrc-paxctl-0.9
  /nix/store/y5rlyv6nz8134s687d95ysc2gakwx7am-patchelf-0.9
copying path '/nix/store/bkx6rzqciq0sdn1z5liard33ffvv1n3s-bash-4.4-p12-doc' from 'https://cache.nixos.org'...
copying path '/nix/store/f1rp3j71id6g6zcmiafrksmw1cgydl9k-bash-4.4-p12-doc' from 'https://cache.nixos.org'...
copying path '/nix/store/d5ki460cwwydf93f31is95sqpcf334r4-bash-4.4-p12-info' from 'https://cache.nixos.org'...
copying path '/nix/store/fskpf2pdlgn4gm2kay7lfbw1cmjil6s3-bash-4.4-p12-man' from 'https://cache.nixos.org'...
copying path '/nix/store/5hszvi0hczzh25mmsz5rkb9qa758c10p-bash-4.4-p12-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/9bkj2zjc8jdzwgwdwb5d890hrhrk9d3g-bash-4.4-p12-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1' from 'https://cache.nixos.org'...
copying path '/nix/store/1sq8mqjly01pb1nf471phgbgc71v12yy-expand-response-params' from 'https://cache.nixos.org'...
copying path '/nix/store/lhp5rw0dagi5mgqwr9i3x41240ba4ypz-gnumake-4.2.1' from 'https://cache.nixos.org'...
copying path '/nix/store/y5rlyv6nz8134s687d95ysc2gakwx7am-patchelf-0.9' from 'https://cache.nixos.org'...
copying path '/nix/store/rf7pnq8qk9bkjpl4s2pm5dm2pk4yqhrc-paxctl-0.9' from 'https://cache.nixos.org'...
copying path '/nix/store/cmxaqb5cbzy4jk26na842n6hy1s4yn19-binutils-wrapper-2.28.1' from 'https://cache.nixos.org'...
copying path '/nix/store/gqg2vrcq7krqi9rrl6pphvsg81sb8pjw-gcc-wrapper-7.3.0' from 'https://cache.nixos.org'...
copying path '/nix/store/l3nz0167a4xhb78ldcjns5p4dwvlm1cw-stdenv' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.36, NixOS, 18.03.132155.b50443b5c4a (Impala)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.0.1`
 - channels(root): `"nixos-18.03"`
 - channels(pirateking): `"nixos-18.03.132083.06c576b0525"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/39690
