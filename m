From: "deliciouslytyped" <deliciouslytyped@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Trouble building eclipse 3.5.2 in old nixpkgs from 2010 (aside: referencing "expired" binary caches)
Date: Fri, 15 Mar 2019 15:48:24 +0000
Message-ID: <57666.c473338548@nixpkgs.nixlore.dev>
In-Reply-To: <57666@nixpkgs.nixlore.dev>
References: <57666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/57666#issuecomment-473338548
X-GitHub-Login: deliciouslytyped
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've run into a new failure while building util-linux-ng
`chmod: changing permissions of '/nix/store/wg33bxhbdnb9hl6asn6gxwrnzfjhdv3w-util-linux-ng-2.18/bin/mount': Operation not permitted
` in
```
make[2]: Entering directory `/build/util-linux-ng-2.18/mount'
building install-binPROGRAMS
test -z "/nix/store/wg33bxhbdnb9hl6asn6gxwrnzfjhdv3w-util-linux-ng-2.18/bin" || /nix/store/7w8b9g33z1vffv6y2swr3dbiddsrysdl-coreutils-8.7/bin/mkdir -p "/nix/store/wg33bxhbdnb9hl6asn6gxwrnzfjhdv3w-util-linux-ng-2.18/bin"
  /bin/sh ../libtool   --mode=install /nix/store/7w8b9g33z1vffv6y2swr3dbiddsrysdl-coreutils-8.7/bin/install -c mount umount '/nix/store/wg33bxhbdnb9hl6asn6gxwrnzfjhdv3w-util-linux-ng-2.18/bin'
libtool: install: /nix/store/7w8b9g33z1vffv6y2swr3dbiddsrysdl-coreutils-8.7/bin/install -c .libs/mount /nix/store/wg33bxhbdnb9hl6asn6gxwrnzfjhdv3w-util-linux-ng-2.18/bin/mount
138: Trace output                                    ok
libtool: install: /nix/store/7w8b9g33z1vffv6y2swr3dbiddsrysdl-coreutils-8.7/bin/install -c .libs/umount /nix/store/wg33bxhbdnb9hl6asn6gxwrnzfjhdv3w-util-linux-ng-2.18/bin/umount
building install-sbinPROGRAMS
test -z "/nix/store/wg33bxhbdnb9hl6asn6gxwrnzfjhdv3w-util-linux-ng-2.18/sbin" || /nix/store/7w8b9g33z1vffv6y2swr3dbiddsrysdl-coreutils-8.7/bin/mkdir -p "/nix/store/wg33bxhbdnb9hl6asn6gxwrnzfjhdv3w-util-linux-ng-2.18/sbin"
  /bin/sh ../libtool   --mode=install /nix/store/7w8b9g33z1vffv6y2swr3dbiddsrysdl-coreutils-8.7/bin/install -c losetup swapon '/nix/store/wg33bxhbdnb9hl6asn6gxwrnzfjhdv3w-util-linux-ng-2.18/sbin'
libtool: install: /nix/store/7w8b9g33z1vffv6y2swr3dbiddsrysdl-coreutils-8.7/bin/install -c losetup /nix/store/wg33bxhbdnb9hl6asn6gxwrnzfjhdv3w-util-linux-ng-2.18/sbin/losetup
libtool: install: /nix/store/7w8b9g33z1vffv6y2swr3dbiddsrysdl-coreutils-8.7/bin/install -c .libs/swapon /nix/store/wg33bxhbdnb9hl6asn6gxwrnzfjhdv3w-util-linux-ng-2.18/sbin/swapon
building install-exec-am
make  install-exec-hook
make[3]: Entering directory `/build/util-linux-ng-2.18/mount'
building install-exec-hook
cd /nix/store/wg33bxhbdnb9hl6asn6gxwrnzfjhdv3w-util-linux-ng-2.18/sbin && ln -sf swapon swapoff
chmod 4755 /nix/store/wg33bxhbdnb9hl6asn6gxwrnzfjhdv3w-util-linux-ng-2.18/bin/mount
chmod: changing permissions of `/nix/store/wg33bxhbdnb9hl6asn6gxwrnzfjhdv3w-util-linux-ng-2.18/bin/mount': Operation not permitted
make[3]: *** [install-exec-hook] Error 1
make[3]: Leaving directory `/build/util-linux-ng-2.18/mount'
make[2]: *** [install-exec-am] Error 2
make[2]: Leaving directory `/build/util-linux-ng-2.18/mount'
make[1]: *** [install-am] Error 2
make[1]: Leaving directory `/build/util-linux-ng-2.18/mount'
make: *** [install-recursive] Error 1

builder for '/nix/store/86jim6yp6kj3p6rqq7apqablida8q094-util-linux-ng-2.18.drv' failed with exit code 2
```
