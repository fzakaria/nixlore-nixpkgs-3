From: "toelke" <toelke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: dockerTools.buildLayeredImage fails while building bulk-layers.drv
Date: Fri, 13 Sep 2019 15:41:04 +0000
Message-ID: <68672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/68672
X-GitHub-Login: toelke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
When trying to delve into using nix to build docker images, I tried building the example:
```
pkgs.dockerTools.buildLayeredImage {
  name = "hello";
  contents = [ pkgs.hello ];
}
```

It fails with:
```
$ nix-build test.nix
these derivations will be built:
  /nix/store/50jhzs5gjlxjyrkz5c7ikmza84m5qlr0-bulk-layers.drv
  /nix/store/xi89g2zr5rw175bvmc6ipigpzlhjfimy-closure.drv
  /nix/store/7p6wg7xiv3wi4fnybaby0k8whf29ic26-closure-paths.drv
  /nix/store/bcg2rgzk48imzxvvqwfw7zwyhsrs1926-hello-granular-docker-layers.drv
  /nix/store/vd38yvwczspa9137l956sxvmnghbjplv-hello-customisation-layer.drv
  /nix/store/la0nnj2f3qh9687hkk0012vn2k6zvh5k-docker-image-hello.tar.gz.drv
building '/nix/store/50jhzs5gjlxjyrkz5c7ikmza84m5qlr0-bulk-layers.drv'...
unpacking sources
variable $src or $srcs should point to the source
builder for '/nix/store/50jhzs5gjlxjyrkz5c7ikmza84m5qlr0-bulk-layers.drv' failed with exit code 1
cannot build derivation '/nix/store/xi89g2zr5rw175bvmc6ipigpzlhjfimy-closure.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/vd38yvwczspa9137l956sxvmnghbjplv-hello-customisation-layer.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/la0nnj2f3qh9687hkk0012vn2k6zvh5k-docker-image-hello.tar.gz.drv': 1 dependencies couldn't be built
error: build of '/nix/store/la0nnj2f3qh9687hkk0012vn2k6zvh5k-docker-image-hello.tar.gz.drv' failed
```

I can reproduce the issue on another machine.

**Metadata**
```
[1 copied, 0.0 MiB DL]
 - system: `"x86_64-linux"`
 - host os: `Linux 4.4.0-18362-Microsoft, Debian GNU/Linux, 9 (stretch)`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3`
 - channels(me): `"nixpkgs-20.03pre192821.b425012fdf4"`
 - nixpkgs: `/home/me/.nix-defexpr/channels/nixpkgs`
```
on one machine and
```
$ nix run nixpkgs.nix-info -c nix-info -m
error: attribute 'nixpkgs' in selection path 'nixpkgs.nix-info' not found
```
(???) on the other.

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/68672
