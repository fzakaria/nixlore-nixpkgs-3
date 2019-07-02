From: "coreyoconnor" <coreyoconnor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pkgsi686Linux.qt5.qtbase fails to build
Date: Tue, 02 Jul 2019 18:03:24 +0000
Message-ID: <63829.c507784904@nixpkgs.nixlore.dev>
In-Reply-To: <63829@nixpkgs.nixlore.dev>
References: <63829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63829#issuecomment-507784904
X-GitHub-Login: coreyoconnor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat that worked for almost everything. Except packages using `-Wno-error=pointer-compare`. That causes a failure. EG: dhcp:

~~~
configure:3799: checking whether the C compiler works
configure:3821: gcc    conftest.c  >&5
cc1: error: -Werror=pointer-compare: no option -Wpointer-compare
configure:3825: $? = 1
configure:3863: result: no
configure: failed program was:
| /* confdefs.h */
| #define PACKAGE_NAME "DHCP"
| #define PACKAGE_TARNAME "dhcp"
| #define PACKAGE_VERSION "4.4.1"
| #define PACKAGE_STRING "DHCP 4.4.1"
<snip>
~~~

I've overrideAttr the dhcp to confirm. There are ~10 other derivations using that warning. Is it necessary to override each individually?
