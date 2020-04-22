From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] nixos/{cri-o,podman}: remove cni-plugins from environment.systemPackages
Date: Wed, 22 Apr 2020 22:51:59 +0000
Message-ID: <85822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85822
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Having `cni-plugins` in systemPackages results in a collision with `iproute`.

```
collision between `/nix/store/8v9yf7card7qpv9rlw84xphvnka96afd-iproute2-5.5.0/bin/bridge' and `/nix/store/xqg5p15znrhbsaszin1vbvmyv076h5az-cni-plugins-0.8.5-bin/bin/bridge'
```

Upstream docs say that a path to the plugins can be passed via config file.

https://github.com/containers/libpod/blob/master/cni/README.md#cni
https://github.com/cri-o/cri-o/blob/master/docs/crio.conf.5.md#crionetwork-table

This is already set for `podman` by [`nixos/containers`](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/virtualisation/containers.nix#L115-L119).

cc @adisbladis @saschagrunert @vdemeester

---
GitHub: https://github.com/NixOS/nixpkgs/pull/85822
base-commit: ffc0e67742b5ecb9116b1fb4689445d5dccf7f40
