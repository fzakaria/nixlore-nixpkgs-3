From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] brotli: fix darwin build
Date: Fri, 05 Jan 2018 18:26:00 +0000
Message-ID: <33341.c355628469@nixpkgs.nixlore.dev>
In-Reply-To: <33341@nixpkgs.nixlore.dev>
References: <33341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33341#issuecomment-355628469
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Any movement on this? I'm attempting to add brotli support to apache httpd, but cannot compile brotli on macOS. Here is the abbreviated output from `nix-build -A  apacheHttpd` using [this tree](https://github.com/efx/nixpkgs/commit/4a883626404c05a355664fde4f58254e6f07b1c4)
```
post-installation fixup
Moving /nix/store/8q2vpqkkwhgfrdxp0ivfq1cxxfp74hql-brotli-1.0.2-lib/lib/pkgconfig to /nix/store/g93ydl55azjp1anfram8kf0j2jj0k59g-brotli-1.0.2-dev/lib/pkgconfig
rmdir: failed to remove '/nix/store/8q2vpqkkwhgfrdxp0ivfq1cxxfp74hql-brotli-1.0.2-lib/lib': Directory not empty
Patching '/nix/store/g93ydl55azjp1anfram8kf0j2jj0k59g-brotli-1.0.2-dev/lib/pkgconfig/libbrotlicommon.pc' includedir to output /nix/store/g93ydl55azjp1anfram8kf0j2jj0k59g-brotli-1.0.2-dev
Patching '/nix/store/g93ydl55azjp1anfram8kf0j2jj0k59g-brotli-1.0.2-dev/lib/pkgconfig/libbrotlidec.pc' includedir to output /nix/store/g93ydl55azjp1anfram8kf0j2jj0k59g-brotli-1.0.2-dev
Patching '/nix/store/g93ydl55azjp1anfram8kf0j2jj0k59g-brotli-1.0.2-dev/lib/pkgconfig/libbrotlienc.pc' includedir to output /nix/store/g93ydl55azjp1anfram8kf0j2jj0k59g-brotli-1.0.2-dev
strip is /nix/store/bhfkh37smh9lc5bngdha6zx98k6w6cgd-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/57jxws8jqbl587msxdrji4c5xsw3d4vi-brotli-1.0.2/bin 
patching script interpreter paths in /nix/store/57jxws8jqbl587msxdrji4c5xsw3d4vi-brotli-1.0.2
strip is /nix/store/bhfkh37smh9lc5bngdha6zx98k6w6cgd-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/g93ydl55azjp1anfram8kf0j2jj0k59g-brotli-1.0.2-dev/lib 
patching script interpreter paths in /nix/store/g93ydl55azjp1anfram8kf0j2jj0k59g-brotli-1.0.2-dev
strip is /nix/store/bhfkh37smh9lc5bngdha6zx98k6w6cgd-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/8q2vpqkkwhgfrdxp0ivfq1cxxfp74hql-brotli-1.0.2-lib/lib 
patching script interpreter paths in /nix/store/8q2vpqkkwhgfrdxp0ivfq1cxxfp74hql-brotli-1.0.2-lib
cycle detected in the references of ‘/nix/store/57jxws8jqbl587msxdrji4c5xsw3d4vi-brotli-1.0.2’
cannot build derivation ‘/nix/store/245xgbn8fmddrrcrsn2x8iaqal7k14p2-apache-httpd-2.4.29.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/245xgbn8fmddrrcrsn2x8iaqal7k14p2-apache-httpd-2.4.29.drv’ failed
```
