From: "asbachb" <asbachb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: factorio: hash mismatch
Date: Thu, 14 May 2020 02:11:13 +0000
Message-ID: <87786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/87786
X-GitHub-Login: asbachb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
nix-shell -p factorio
these derivations will be built:
  /nix/store/zcvahc2w22qkg325lfk5q18x91y0qylh-factorio_alpha_x64-0.17.79.tar.xz.drv
  /nix/store/wzjzgvvmsllf4s7larn0kivfcbhnz291-factorio-alpha-0.17.79.drv
these paths will be fetched (0.02 MiB download, 0.08 MiB unpacked):
  /nix/store/1v0410l20p343l6cvpijz8bi4if2ysh6-gcc-wrapper-9.2.0
  /nix/store/vilh5ays3ymz3xkwk0fri2a70lha7pfc-stdenv-linux
copying path '/nix/store/1v0410l20p343l6cvpijz8bi4if2ysh6-gcc-wrapper-9.2.0' from 'https://cache.nixos.org'...
building '/nix/store/zcvahc2w22qkg325lfk5q18x91y0qylh-factorio_alpha_x64-0.17.79.tar.xz.drv'...
copying path '/nix/store/vilh5ays3ymz3xkwk0fri2a70lha7pfc-stdenv-linux' from 'https://cache.nixos.org'...

trying https://factorio.com/get-download/0.17.79/alpha/linux64
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100   317    0   317    0     0    551      0 --:--:-- --:--:-- --:--:--   550
100  9595    0  9595    0     0   8699      0 --:--:--  0:00:01 --:--:--  8699
hash mismatch in fixed-output derivation '/nix/store/82dlfppb96jn66xljn3z02nacmb2pxn2-factorio_alpha_x64-0.17.79.tar.xz':
  wanted: sha256:1fg2wnia6anzya4m53jf2xqwwspvwskz3awdb3j0v3fzijps94wc
  got:    sha256:184zvbk4l8ra32lhcb5jx5skn9qpw9mknf5l2nfqaj08zpp63wy2
cannot build derivation '/nix/store/wzjzgvvmsllf4s7larn0kivfcbhnz291-factorio-alpha-0.17.79.drv': 1 dependencies couldn't be built
error: build of '/nix/store/wzjzgvvmsllf4s7larn0kivfcbhnz291-factorio-alpha-0.17.79.drv' failed
```

**Notify maintainers**
@Baughn @elitak 

**Metadata**
```
 nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.35, NixOS, 20.03.1619.ab3adfe1c76 (Markhor)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.4`
 - channels(root): `"nixos-20.03.1619.ab3adfe1c76, nixos-unstable-20.09pre223023.fce7562cf46"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos
```

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/87786
