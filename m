From: "eburimu" <eburimu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: linux kernel doesn't cross compile
Date: Thu, 22 Nov 2018 14:44:41 +0000
Message-ID: <50915.c441051121@nixpkgs.nixlore.dev>
In-Reply-To: <50915@nixpkgs.nixlore.dev>
References: <50915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/50915#issuecomment-441051121
X-GitHub-Login: eburimu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
propagatedNativeBuildInputs = [ perl openssl ];
```
The above leads to:
```
 9962 shrinking RPATHs of ELF executables and libraries in /nix/store/5qckfkz4w45v1ar16fqmsp0l6q8pql2h-linux-config-4.19.2-armv7l-unknown-linux-gnueabihf
 9963 armv7l-unknown-linux-gnueabihf-strip is /nix/store/dx260wiskgwhz0qjz4ahlvch1v58g1cb-armv7l-unknown-linux-gnueabihf-binutils-2.30/bin/armv7l-unknown-linux-gnueabihf-strip
 9964 patching script interpreter paths in /nix/store/5qckfkz4w45v1ar16fqmsp0l6q8pql2h-linux-config-4.19.2-armv7l-unknown-linux-gnueabihf
 9965 checking for references to /build/ in /nix/store/5qckfkz4w45v1ar16fqmsp0l6q8pql2h-linux-config-4.19.2-armv7l-unknown-linux-gnueabihf...
 9966 mkdir: cannot create directory '/nix/store/5qckfkz4w45v1ar16fqmsp0l6q8pql2h-linux-config-4.19.2-armv7l-unknown-linux-gnueabihf': Not a directory
 9967 builder for '/nix/store/hyfba8lmyk5v7npdzh5q9p6cgcag6b4m-linux-config-4.19.2-armv7l-unknown-linux-gnueabihf.drv' failed with exit code 1
 9968 cannot build derivation '/nix/store/6glygcvyn1l9mgg4dvwnmf85rpgskhgv-linux-4.19.2-armv7l-unknown-linux-gnueabihf.drv': 1 dependencies couldn't be built
 9969 building '/nix/store/n2a79nzscklpm6mza5ck4k1fqzh3yfpv-man-db-2.7.5-armv7l-unknown-linux-gnueabihf.drv'...
 9970 cannot build derivation '/nix/store/h4x0zknjnzsa0f3qbv6ir7wwx6p6hiqh-nixos-system-nixos-19.03.git.ff0acea-armv7l-unknown-linux-gnueabihf.drv': 1 dependencies couldn't be built
 9971 building '/nix/store/86y09wgzggk1asnvp8rj53n5rp17x0d7-pcre-8.42-armv7l-unknown-linux-gnueabihf.drv'...
 9972 cannot build derivation '/nix/store/jwny64qy85vijbrn496za9p4hncn6g4x-nixos-sd-image-19.03.git.ff0acea-armv7l-linux.img-armv7l-unknown-linux-gnueabihf.drv': 1 dependencies couldn't be built
 9973 error: build of '/nix/store/jwny64qy85vijbrn496za9p4hncn6g4x-nixos-sd-image-19.03.git.ff0acea-armv7l-linux.img-armv7l-unknown-linux-gnueabihf.drv' failed
```
