From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xterm: set luit path
Date: Wed, 16 Dec 2026 17:45:49 +0000
Message-ID: <601138.r6376842361@nixpkgs.nixlore.dev>
In-Reply-To: <601138@nixpkgs.nixlore.dev>
References: <601138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601138#pullrequestreview-6376842361
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Everything below built/tested on `x86_64-linux`, after cherry-picking [the commit](https://github.com/NixOS/nixpkgs/pull/601138/commits/98c32dda54a1fc56e62f63206507a2b887358362) onto [recent nixos-unstable](https://github.com/NixOS/nixpkgs/tree/0e38b80e89954d74990f056730ca713b6d95cdd6).

- [x] `pkgs{,Cross.{aarch64-multiplatform,musl64},Static,i686Linux}.xterm` build
- [x] `pkgs.xterm.tests` build/pass
- [x] `${pkgsStatic.xterm}/bin/xterm` starts and shows window
- [x] `${pkgs.xterm}/bin/xterm` starts and shows window
- [x] `${pkgs.xterm}/bin/xterm` respects color settings in `.Xresources`
- [x] `${pkgs.xterm}/bin/xterm -n my-title` uses proper window name
- [x] `${pkgs.xterm}/bin/xterm python3` starts Python in terminal

The change itself looks good to me.

I have two very weak suggestions ... feel free to ignore them.

Reviewed-by: Yarny0 <Yarny0@users.noreply.github.com>
