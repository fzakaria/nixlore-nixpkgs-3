From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libindicator: Fix indicator path
Date: Wed, 12 Feb 2020 03:40:26 +0000
Message-ID: <79832.c585011913@nixpkgs.nixlore.dev>
In-Reply-To: <79832@nixpkgs.nixlore.dev>
References: <79832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79832#issuecomment-585011913
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

pkg-config actually supports installing relative to a package prefix, so a package would do

```ShellSession
$ libdir=/nix/store/my-app/lib
$ nix-shell -p pkg-config libindicator --run "pkg-config indicator3-0.4 --define-variable=libdir='$libdir' --variable indicatordir"
/nix/store/my-app/lib/indicators3/7/
```

See https://www.bassi.io/articles/2018/03/15/pkg-config-and-paths/

If there are such packages, they would work before but not after this patch removed `${libdir}` from the .pc file.
