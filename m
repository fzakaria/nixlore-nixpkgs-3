From: "ivan" <ivan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jdk11_headless: fix the build on amd64
Date: Thu, 13 Dec 2018 10:28:23 +0000
Message-ID: <51860.c446918737@nixpkgs.nixlore.dev>
In-Reply-To: <51860@nixpkgs.nixlore.dev>
References: <51860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51860#issuecomment-446918737
X-GitHub-Login: ivan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/ivan/nixpkgs/commit/8619db9a60063be230878f2595c53e2f13f81bde#diff-077ce81757f14244afe7a85de7a5bcadR67 gives me

```
configuring
configure flags: --prefix=/nix/store/jk5fhnac8clq6zzkwla7dky4w0xbci9v-openjdk-11.0.1-b13 \'--with-boot-jdk=/nix/store/i0himc6fzacdjkhasw5bmwkywdmpi89b-openjdk-bootstrap/lib/openjdk\' \'--with-update-version=11.0.1\' \'--with-build-number=13\' \'--with-milestone=fcs\' \'--enable-unlimited-crypto\' \'--disable-debug-symbols\' \'--with-zlib=system\' \'--with-giflib=system\' \'--with-stdc++lib=dynamic\' \'--with-extra-cflags=-Wno-error=deprecated-declarations -Wno-error=format-contains-nul -Wno-error=unused-result\' \'--with-jvm-features=zgc\' \'--enable-headless-only\'
Runnable configure script is not present
Generating runnable configure script at /build/jdk11u-jdk-11.0.1+13/build/.configure-support/generated-configure.sh
Using autoconf at /nix/store/sbyml1y5m5d6zp4mf9lrb7n5x7p8bkfj-autoconf-2.69/bin/autoconf [autoconf (GNU Autoconf) 2.69]
configure: error: invalid variable name: `'--with-boot-jdk'
configure exiting with result code 1
builder for '/nix/store/lp2nz72hzb7ra6g0v0m4c5c78hzny3a1-openjdk-11.0.1-b13.drv' failed with exit code 1
error: build of '/nix/store/lp2nz72hzb7ra6g0v0m4c5c78hzny3a1-openjdk-11.0.1-b13.drv' failed
```
