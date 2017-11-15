From: "mikefaille" <mikefaille@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Collision between gotools and coreutils
Date: Wed, 15 Nov 2017 17:14:41 +0000
Message-ID: <31708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31708
X-GitHub-Login: mikefaille
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
`link` binary is on collision when we espect having `gotools` and `coreutil` in same env.  

Here is the error :

```
collision between `/nix/store/vp8y0rh8rq7vikbbrpf28jfym79xq9z8-coreutils-8.28/bin/link' and `/nix/store/j533xdkapn8bmp2j3sd94sqpkrhwz0gg-gotools-20160519-9ae4729-bin/bin/link'
created 12464 symlinks in user environment
```

### Steps to reproduce

Just configure `gotools` and `coreutils` in the same env.


## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.13.10, NixOS, 17.09.1922.21bb269a32 (Hummingbird)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 1.11.15`
 - channels(michael): `"nixos-17.09-17.09.2055.c19136c4c9"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/31708
