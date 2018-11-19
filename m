From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: staging-next: not allowed to refer to the following paths
Date: Mon, 19 Nov 2018 20:22:47 +0000
Message-ID: <50570.c440029391@nixpkgs.nixlore.dev>
In-Reply-To: <50570@nixpkgs.nixlore.dev>
References: <50570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/50570#issuecomment-440029391
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, in the RUNPATH:
```
❯ readelf --dynamic $(nix eval -f ~/nixpkgs bc --raw)/bin/bc

Dynamic section at offset 0x14c08 contains 31 entries:
  Tag        Type                         Name/Value
 0x0000000000000001 (NEEDED)             Shared library: [libfl.so.2]
 0x0000000000000001 (NEEDED)             Shared library: [libreadline.so.6]
 0x0000000000000001 (NEEDED)             Shared library: [libncursesw.so.6]
 0x0000000000000001 (NEEDED)             Shared library: [libc.so.6]
 0x000000000000001d (RUNPATH)            Library runpath: [/nix/store/7x0ggazahf40awkbyyn6byra7hcinssm-flex-2.6.4/lib:/nix/store/ip6g41nlyp2x3hj1snkzxy9g9r5bdd71-ncurses-6.1-20181027/lib:/nix/store/yh44yffmppbfxmkcnvg6l80qhvf4ib0r-readline-6.3p08/lib:/nix/store/i9h0lhl5s9sny3frn7acv062mqklv38b-glibc-2.27/lib]
