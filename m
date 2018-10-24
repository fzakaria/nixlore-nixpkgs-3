From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fmtlib: add pkgconfig
Date: Wed, 24 Oct 2018 13:24:24 +0000
Message-ID: <48960.c432654395@nixpkgs.nixlore.dev>
In-Reply-To: <48960@nixpkgs.nixlore.dev>
References: <48960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48960#issuecomment-432654395
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
$ cd /etc/nix-overlay-sway
$ cat $(nix-build build.nix | grep fmt)/share/pkgconfig/fmt.pc
prefix=/nix/store/6vdylp1wysqkk2szkwxgwafgkckvnj6z-fmt-5.2.1
exec_prefix=/nix/store/6vdylp1wysqkk2szkwxgwafgkckvnj6z-fmt-5.2.1
libdir=/nix/store/6vdylp1wysqkk2szkwxgwafgkckvnj6z-fmt-5.2.1/lib
includedir=/nix/store/6vdylp1wysqkk2szkwxgwafgkckvnj6z-fmt-5.2.1/include

Name: fmt
Description: A modern formatting library
Version: 5.2.1
Libs: -L${libdir} -lfmt
Cflags: -I${includedir}
```
