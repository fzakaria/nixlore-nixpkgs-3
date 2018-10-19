From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: unable to nix-build if cache is serving bad data
Date: Fri, 19 Oct 2018 18:50:45 +0000
Message-ID: <48720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/48720
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
I'm not entirely sure what's going on yet, but it looks like my cache has a bad narinfo/nar for a single path.

Unexpectedly, it seems to be blocking me from building my system configuration, even though it could just build this derivation locally.

I know other paths from the cache worked, as I saw it successfully downloading them.

Indeed, temporarily removing `nixcache.cluster.lol` as a binary cache causes it to just build the package and proceed on.

I even deleted the narinfo for that path (`https://nixcache.cluster.lol/ackcmvkbhnflacv13c82yahpxzacbpdg.narinfo`) (I think?) but it had no effect.

Can I:
* tell Nix to forget about the bad sig it saw from my cache?
* tell Nix to try another cache, or try building locally, instead of giving up?

```
+ set -euo pipefail
+ unset NIX_PATH
+ unset NIXOS_CONFIG
+ closure=../../default.nix
+ nixcfg=/etc/nixcfg
++ /etc/nixcfg/build.sh
+ set -euo pipefail
+ nix-build --show-trace --no-out-link --option build-cores 0 --option extra-binary-caches 'https://nixcache.cluster.lol https://cache.nixos.org' --option trusted-public-keys 'nixcache.cluster.lol-1:DzcbPT+vsJ5LdN1WjWxJPmu+BeU891mgsrRa2X+95XM= cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=' /etc/nixcfg/default.nix
these derivations will be built:
  /nix/store/sssj0fv9dpiczcc39i48hjmlhnl8ggy8-etc.drv
  /nix/store/xvmxj59slxxgaja6njyqw1ymcmrgrxr3-nixos-system-kix.cluster.lol-19.03pre-git.drv
these paths will be fetched (0.00 MiB download, 0.00 MiB unpacked):
  /nix/store/ackcmvkbhnflacv13c82yahpxzacbpdg-kubernetes-addons
warning: substituter 'https://nixcache.cluster.lol' does not have a valid signature for path '/nix/store/ackcmvkbhnflacv13c82yahpxzacbpdg-kubernetes-addons'
cannot build derivation '/nix/store/sssj0fv9dpiczcc39i48hjmlhnl8ggy8-etc.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/xvmxj59slxxgaja6njyqw1ymcmrgrxr3-nixos-system-kix.cluster.lol-19.03pre-git.drv': 1 dependencies couldn't be built
error: build of '/nix/store/xvmxj59slxxgaja6njyqw1ymcmrgrxr3-nixos-system-kix.cluster.lol-19.03pre-git.drv' failed
+ results=


```


## Technical details

```
 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.48, NixOS, 18.03.132610.49a6964a425 (Impala)`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.0.2`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/48720
