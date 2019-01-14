From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] attr: fix issues with 2.4.48
Date: Mon, 14 Jan 2019 23:50:03 +0000
Message-ID: <53946.c454208038@nixpkgs.nixlore.dev>
In-Reply-To: <53946@nixpkgs.nixlore.dev>
References: <53946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53946#issuecomment-454208038
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Just a thought: is the list over on #53716 complete?

No, just random stuff I found while I was looking for something else, though it shouldn't be a huge amount. Full build log search on hydra would be awesome...

... a while later

Scrambled together some shell scripts and got a full list of x86_64-linux packages who's build log contains `attr/xattr.h: No such file or directory`:
>   nixpkgs.aide.x86_64-linux
  nixpkgs.bcachefs-tools.x86_64-linux
  nixpkgs.diod.x86_64-linux
  nixpkgs.haskellPackages.xattr.x86_64-linux
  nixpkgs.mhddfs.x86_64-linux
  nixpkgs.smbnetfs.x86_64-linux

(edit: removed duplicates)

That's not really a lot, so I agree, it's probably better to fix those instead.
