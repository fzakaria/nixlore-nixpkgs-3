From: "NeQuissimus" <NeQuissimus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: minikube: Cannot build glusterfs
Date: Tue, 20 Jun 2017 01:27:38 +0000
Message-ID: <26721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26721
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
When installing minikube 0.19 (or, in my case upgrading from 0.17.1), glusterfs 3.10.2 will be built (not sure why, a simple `nix-env -i glusterfs` pulls from the cache.
While building glusterfs, the build fails.

```
Making install in contrib/fuse-util
 /nix/store/v64g1yg79b4i3cc7ajxzi5gik4sq2737-coreutils-8.27/bin/mkdir -p '/nix/store/97zxskqvy43wznmdjfq6wd92gk7y4k25-glusterfs-3.10.2/nix/store/97zxskqvy43wznmdjfq6wd92gk7y4k25-glusterfs-3.10.2/bin'
  /nix/store/wb34dgkpmnssjkq7yj4qbjqxpnapq0lw-bash-4.4-p12/bin/bash ../../libtool --quiet  --mode=install /nix/store/v64g1yg79b4i3cc7ajxzi5gik4sq2737-coreutils-8.27/bin/install -c fusermount-glusterfs '/nix/store/97zxskqvy43wznmdjfq6wd92gk7y4k25-glusterfs-3.10.2/nix/store/97zxskqvy43wznmdjfq6wd92gk7y4k25-glusterfs-3.10.2/bin'
chown: invalid user: 'root'
chmod: changing permissions of '/nix/store/97zxskqvy43wznmdjfq6wd92gk7y4k25-glusterfs-3.10.2/nix/store/97zxskqvy43wznmdjfq6wd92gk7y4k25-glusterfs-3.10.2/bin/fusermount-glusterfs': Operation not permitted
make[3]: *** [Makefile:765: install-exec-hook] Error 1
make[2]: *** [Makefile:702: install-exec-am] Error 2
make[1]: *** [Makefile:647: install-am] Error 2
make: *** [Makefile:593: install-recursive] Error 1
builder for ‘/nix/store/5m9whw323byl3q9a1wsrv5fm160s74n5-glusterfs-3.10.2.drv’ failed with exit code 2
cannot build derivation ‘/nix/store/xqyj3n4ad89cg958sh3hd8xvgahcix8p-xen-4.5.5.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/ygszlq5xsc1r4dy3kq2splgzzmryp3c5-libvirt-3.1.0.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/6lkanhdsngi0f54d64h80fv53qz0np0v-minikube-0.19.0.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/6lkanhdsngi0f54d64h80fv53qz0np0v-minikube-0.19.0.drv’ failed
```

### Steps to reproduce
`nix-env -iA unstable.minikube`
(My unstable channel is nixos-unstable)

## Technical details

* System: 17.09pre109232.7e10ecb763 (Hummingbird)
* Nix version: nix-env (Nix) 1.11.10
* Nixpkgs version: "17.09pre109232.7e10ecb763"
* Sandboxing enabled: build-use-sandbox = true

---
GitHub: https://github.com/NixOS/nixpkgs/issues/26721
