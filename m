From: "exarkun" <exarkun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nspr doesn't cross compile
Date: Mon, 19 Nov 2018 02:01:46 +0000
Message-ID: <50656.c439749738@nixpkgs.nixlore.dev>
In-Reply-To: <50656@nixpkgs.nixlore.dev>
References: <50656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/50656#issuecomment-439749738
X-GitHub-Login: exarkun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The complete configure output, fwiw:

```
configure flags: --disable-static --prefix=/nix/store/7syq5n24xbyq08yj8wzin8s6z8z8rfq2-nspr-4.19-armv7l-unknown-linux-gnueabihf --bindir=/nix/store/lvv8xgzf5d4vn1f9vyni51lbpkxgxg7w-nspr-4.19-armv7l-unknown-linux-gnueabihf-dev/bin --sbindir=/nix/store/lvv8xgzf5d4vn1f9vyni5
1lbpkxgxg7w-nspr-4.19-armv7l-unknown-linux-gnueabihf-dev/sbin --includedir=/nix/store/lvv8xgzf5d4vn1f9vyni51lbpkxgxg7w-nspr-4.19-armv7l-unknown-linux-gnueabihf-dev/include --oldincludedir=/nix/store/lvv8xgzf5d4vn1f9vyni51lbpkxgxg7w-nspr-4.19-armv7l-unknown-linux-gnueabihf
-dev/include --mandir=/nix/store/lvv8xgzf5d4vn1f9vyni51lbpkxgxg7w-nspr-4.19-armv7l-unknown-linux-gnueabihf-dev/share/man --infodir=/nix/store/lvv8xgzf5d4vn1f9vyni51lbpkxgxg7w-nspr-4.19-armv7l-unknown-linux-gnueabihf-dev/share/info --docdir=/nix/store/7syq5n24xbyq08yj8wzin
8s6z8z8rfq2-nspr-4.19-armv7l-unknown-linux-gnueabihf/share/doc/ --libdir=/nix/store/7syq5n24xbyq08yj8wzin8s6z8z8rfq2-nspr-4.19-armv7l-unknown-linux-gnueabihf/lib --libexecdir=/nix/store/7syq5n24xbyq08yj8wzin8s6z8z8rfq2-nspr-4.19-armv7l-unknown-linux-gnueabihf/libexec --lo
caledir=/nix/store/7syq5n24xbyq08yj8wzin8s6z8z8rfq2-nspr-4.19-armv7l-unknown-linux-gnueabihf/share/locale --enable-optimize --disable-debug --build=x86_64-unknown-linux-gnu --host=armv7l-unknown-linux-gnueabihf
configure: WARNING: unrecognized options: --disable-static
checking build system type... x86_64-unknown-linux-gnu
checking host system type... armv7l-unknown-linux-gnueabihf
checking target system type... armv7l-unknown-linux-gnueabihf
checking for whoami... /nix/store/wm8va53fh5158ipi0ic9gir64hrvqv1z-coreutils-8.29/bin/whoami
checking for armv7l-unknown-linux-gnueabihf-gcc... armv7l-unknown-linux-gnueabihf-gcc
checking whether the C compiler works... yes
checking for C compiler default output file name... a.out
checking for suffix of executables...
checking whether we are cross compiling... yes
checking for suffix of object files... o
checking whether we are using the GNU C compiler... yes
checking whether armv7l-unknown-linux-gnueabihf-gcc accepts -g... yes
checking for armv7l-unknown-linux-gnueabihf-gcc option to accept ISO C89... none needed
checking for armv7l-unknown-linux-gnueabihf-ranlib... armv7l-unknown-linux-gnueabihf-ranlib
checking for as... no
checking for ar... no
checking for ld... no
checking for link... /nix/store/wm8va53fh5158ipi0ic9gir64hrvqv1z-coreutils-8.29/bin/link
checking for strip... no
checking for windres... no
checking how to run the C preprocessor... armv7l-unknown-linux-gnueabihf-gcc -E
checking for gcc -pipe support... no
checking for pragma diagnostic... no
checking whether C compiler supports -fprofile-generate... yes
checking for visibility(hidden) attribute... yes
checking for visibility pragma support... yes
checking for perl5... no
checking for perl... no
checking for dlopen in -ldl... yes
checking dlfcn.h usability... yes
checking dlfcn.h presence... yes
checking for dlfcn.h... yes
checking whether armv7l-unknown-linux-gnueabihf-gcc needs -traditional... no
checking for dladdr... yes
checking for gettid... no
checking for lchown... yes
checking for setpriority... yes
checking for strerror... yes
checking for syscall... yes
checking for secure_getenv... yes
checking for __secure_getenv... no
checking for pthread_create in -lpthreads... no
checking for pthread_create in -lpthread... yes
checking whether armv7l-unknown-linux-gnueabihf-gcc accepts -pthread... yes
```
