From: "xzfc" <xzfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Wine crashes on opengl/direct3d apps when using proprietary nvidia driver
Date: Thu, 23 Nov 2017 22:52:05 +0000
Message-ID: <31989.c346706486@nixpkgs.nixlore.dev>
In-Reply-To: <31989@nixpkgs.nixlore.dev>
References: <31989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31989#issuecomment-346706486
X-GitHub-Login: xzfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After some research I've found that Archlinux recently have same problem and it was fixed by removing `-z,now` from LDFLAGS.
https://bugs.winehq.org/show_bug.cgi?id=43530#c24
https://git.archlinux.org/svntogit/community.git/commit/trunk?h=packages/wine&id=ada0c32d9441c4857e789ad2bb3a0d7e1198b849

Fixed for me by adding `hardeningDisable = [ "bindnow" ];` ([patch](https://github.com/xzfc/nixpkgs/commit/04f33baba121e0fc790579c74607bf775c2d596c)). Tested only `wineUnstable`.
