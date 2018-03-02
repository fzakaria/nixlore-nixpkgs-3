From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] memtester: fix cross build
Date: Fri, 02 Mar 2018 11:19:04 +0000
Message-ID: <36207.c369895319@nixpkgs.nixlore.dev>
In-Reply-To: <36207@nixpkgs.nixlore.dev>
References: <36207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36207#issuecomment-369895319
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36207&attempt_id=e3af542f-0d13-4b63-b82c-68dbe4eecee8)

Partial log (click to expand)
```
mkdir -m 755 -p /nix/store/c4kh55jyc8lf6yl8rhn5z0ibvc27hr68-memtester-4.3.0/{bin,man/man8}
install -m 755 memtester /nix/store/c4kh55jyc8lf6yl8rhn5z0ibvc27hr68-memtester-4.3.0/bin/
gzip -c memtester.8 >memtester.8.gz ; install -m 644 memtester.8.gz /nix/store/c4kh55jyc8lf6yl8rhn5z0ibvc27hr68-memtester-4.3.0/man/man8/
post-installation fixup
moving /nix/store/c4kh55jyc8lf6yl8rhn5z0ibvc27hr68-memtester-4.3.0/man to /nix/store/c4kh55jyc8lf6yl8rhn5z0ibvc27hr68-memtester-4.3.0/share/man
gzipping man pages under /nix/store/c4kh55jyc8lf6yl8rhn5z0ibvc27hr68-memtester-4.3.0/share/man/
strip is /nix/store/4sdh09gmvl15cy0zb6i7mbvxh5syz206-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/c4kh55jyc8lf6yl8rhn5z0ibvc27hr68-memtester-4.3.0/bin
patching script interpreter paths in /nix/store/c4kh55jyc8lf6yl8rhn5z0ibvc27hr68-memtester-4.3.0
/nix/store/c4kh55jyc8lf6yl8rhn5z0ibvc27hr68-memtester-4.3.0
```
