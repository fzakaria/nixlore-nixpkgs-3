From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pkg-config does not know any libraries.
Date: Fri, 04 Feb 2022 20:08:42 +0000
Message-ID: <64530.c1030313034@nixpkgs.nixlore.dev>
In-Reply-To: <64530@nixpkgs.nixlore.dev>
References: <64530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/64530#issuecomment-1030313034
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@tv42 it now sets `PKG_CONFIG_PATH_FOR_TARGET` as part of improved cross-compilation support. Nonetheless, pkg-config works correctly:
```
$ nix-shell -p systemd pkgconfig --run 'pkg-config --libs libsystemd'
-L/nix/store/zc9r3iin18bccr3sjgwsgd6snp8g9g27-systemd-249.7/lib -lsystemd
```
