From: "jul1u5" <jul1u5@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `texlive.combine` fails to build
Date: Fri, 27 Mar 2020 19:28:35 +0000
Message-ID: <83522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/83522
X-GitHub-Login: jul1u5
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
`texlive.combine` fails to build

**To Reproduce**
```bash
$ nix-shell -p 'texlive.combine { }'                                            
these derivations will be built:
  /nix/store/x19ks22ag712scj1jl0jp8vqwf2rcpr8-texlive-combined-2019.drv
building '/nix/store/x19ks22ag712scj1jl0jp8vqwf2rcpr8-texlive-combined-2019.drv'...
created 1 symlinks in user environment
/nix/store/bd3xj2p79zrqkz9xr8daq6752avvv90f-stdenv-linux/setup: line 1304: cd: ./share/texmf/web2c/: No such file or directory
builder for '/nix/store/x19ks22ag712scj1jl0jp8vqwf2rcpr8-texlive-combined-2019.drv' failed with exit code 1
error: build of '/nix/store/x19ks22ag712scj1jl0jp8vqwf2rcpr8-texlive-combined-2019.drv' failed
```

**Additional context**
The error is: `cd: ./share/texmf/web2c/: No such file or directory`. And I think it happens here:
https://github.com/NixOS/nixpkgs/blob/master/pkgs/tools/typesetting/tex/texlive/combine.nix#L103

**Metadata**
```bash
$ nix-shell -p nix-info --run "nix-info -m"                                                                                                  
 - system: `"x86_64-linux"`
 - host os: `Linux 5.5.9, NixOS, 20.09pre218482.3320a06049f (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.3`
 - channels(julius): `""`
 - channels(root): `"nixos-20.09pre218482.3320a06049f"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos
```

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: [texlive.combine]
# a list of nixos modules affected by the problem
module: [texlive]
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/83522
