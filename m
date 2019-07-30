From: "steinitznavican" <steinitznavican@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] scikits-odes: init at 2.4.0
Date: Tue, 30 Jul 2019 13:05:22 +0000
Message-ID: <64195.c516409938@nixpkgs.nixlore.dev>
In-Reply-To: <64195@nixpkgs.nixlore.dev>
References: <64195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64195#issuecomment-516409938
X-GitHub-Login: steinitznavican
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The nix derivation uses cmake to generate

```
-DCMAKE_FIND_PACKAGE_NO_SYSTEM_PACKAGE_REGISTRY=ON \
-DCMAKE_FIND_PACKAGE_NO_PACKAGE_REGISTRY=ON \
-DCMAKE_EXPORT_NO_PACKAGE_REGISTRY=ON \
-DCMAKE_BUILD_TYPE=Release \
-DCMAKE_SKIP_BUILD_RPATH=ON \
-DCMAKE_INSTALL_INCLUDEDIR=/nix/store/hq8bh2mwhm10vwr9w38n2hy3zrw1q2zz-sundials-3.2.1/include \
-DCMAKE_INSTALL_LIBDIR=/nix/store/hq8bh2mwhm10vwr9w38n2hy3zrw1q2zz-sundials-3.2.1/lib \
-DCMAKE_INSTALL_NAME_DIR=/nix/store/hq8bh2mwhm10vwr9w38n2hy3zrw1q2zz-sundials-3.2.1/lib \
-DCMAKE_POLICY_DEFAULT_CMP0025=NEW \
-DCMAKE_OSX_DEPLOYMENT_TARGET= \
-DCMAKE_OSX_SYSROOT= \
-DCMAKE_FIND_FRAMEWORK=last \
-DCMAKE_STRIP=/nix/store/p20s2ajhyhq6lbjsdyywsnvz3xf41jz8-cctools-binutils-darwin/bin/strip \
-DCMAKE_RANLIB=/nix/store/p20s2ajhyhq6lbjsdyywsnvz3xf41jz8-cctools-binutils-darwin/bin/ranlib \
-DCMAKE_AR=/nix/store/p20s2ajhyhq6lbjsdyywsnvz3xf41jz8-cctools-binutils-darwin/bin/ar \
-DCMAKE_C_COMPILER=clang \
-DCMAKE_CXX_COMPILER=clang++ \
-DCMAKE_INSTALL_PREFIX=/nix/store/hq8bh2mwhm10vwr9w38n2hy3zrw1q2zz-sundials-3.2.1 \
-DEXAMPLES_INSTALL_PATH=/nix/store/hq8bh2mwhm10vwr9w38n2hy3zrw1q2zz-sundials-3.2.1/share/examples \
-DEXAMPLES_INSTALL=ON \
-DEXAMPLES_ENABLE_C=ON \
-DSUNDIALS_INDEX_TYPE=int32_t \
-DLAPACK_ENABLE=ON \
-DLAPACK_LIBRARIES=/nix/store/qcjzcrxwynyd7xyay58r3kl6qxq6qpxw-openblas-0.3.6/lib/libblas.dylib;/nix/store/qcjzcrxwynyd7xyay58r3kl6qxq6qpxw-openblas-0.3.6/lib/liblapack.dylib
```

@flokli if I run cmake outside of nix, I get a populated directory. How do I retain the equivalent directory in nix?
