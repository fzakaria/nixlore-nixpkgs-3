From: "dvc94ch" <dvc94ch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] glibc, gcc: closure-size fixes for ARM targets
Date: Mon, 06 Jun 2016 17:36:56 +0000
Message-ID: <15867.c224030896@nixpkgs.nixlore.dev>
In-Reply-To: <15867@nixpkgs.nixlore.dev>
References: <15867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15867#issuecomment-224030896
X-GitHub-Login: dvc94ch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After checking out this branch and rebasing it on master I'm having an issue with:
`nix-build pkgs/stdenv/linux/make-bootstrap-tools-cross.nix -A armv7l`

``` sh
/nix/store/g8wapfiw6y5237q3r1xwi38yqsmrvm50-binutils-2.26-armv7l-unknown-linux-gnueabi/armv7l-unknown-linux-gnueabi/bin/ld: cannot find -lcrypt
/nix/store/g8wapfiw6y5237q3r1xwi38yqsmrvm50-binutils-2.26-armv7l-unknown-linux-gnueabi/armv7l-unknown-linux-gnueabi/bin/ld: cannot find -lm
collect2: error: ld returned 1 exit status
Makefile:716: recipe for target 'busybox_unstripped' failed
make: *** [busybox_unstripped] Error 1
builder for ‘/nix/store/11kp4ysi6nxwjlvs1k0jdmg4djyczd98-busybox-1.23.2-armv7l-unknown-linux-gnueabi.drv’ failed with exit code 2
error: build of ‘/nix/store/11kp4ysi6nxwjlvs1k0jdmg4djyczd98-busybox-1.23.2-armv7l-unknown-linux-gnueabi.drv’ failed
```
