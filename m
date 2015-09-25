From: "DamienCassou" <DamienCassou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Can't build texlive scheme-full
Date: Fri, 25 Sep 2015 05:51:14 +0000
Message-ID: <10051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10051
X-GitHub-Login: DamienCassou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have that in `system.nix`:

``` nix
{
  texlive = texlive.combine {
    inherit (texlive) scheme-full;
  };
}
```

```
download-from-binary-cache.pl: still waiting for ‘http://hydra.nixos.org/rdahcmi7f8792c25idhgd6zwkfd37fr4.narinfo’ after 5 seconds...
these derivations will be built:
  /nix/store/6vbgnp1hawagf2kv2phhxln4jdc59702-texlive-combined-2015.drv
building path(s) ‘/nix/store/rdahcmi7f8792c25idhgd6zwkfd37fr4-texlive-combined-2015’
while setting up the build environment: executing ‘/nix/store/bfd579lvzlgcqcsbbs4n4aji7sxm45nx-bash-4.3-p42/bin/bash’: Argument list too long
builder for ‘/nix/store/6vbgnp1hawagf2kv2phhxln4jdc59702-texlive-combined-2015.drv’ failed with exit code 1
error: build of ‘/nix/store/6vbgnp1hawagf2kv2phhxln4jdc59702-texlive-combined-2015.drv’ failed
```

Is it possible that this `Argument list too long` comes from the too large `scheme-full`?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/10051
